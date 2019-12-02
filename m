From: "teal77" <teal77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: flutter
Date: Mon, 02 Dec 2019 16:19:47 +0000
Message-ID: <36759.c560467495@nixpkgs.nixlore.dev>
In-Reply-To: <36759@nixpkgs.nixlore.dev>
References: <36759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36759#issuecomment-560467495
X-GitHub-Login: teal77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had some success trying to "sed the source code of flutter so it tries using a lockfile that isn't in the nix store".
```
{ stdenv, fetchurl, git, curl, unzip, which, xz}:

stdenv.mkDerivation rec {
  name = "flutter";
  version = "1.9.1+hotfix.6";
  src = fetchurl {
    url = "https://storage.googleapis.com/flutter_infra/releases/stable/linux/flutter_linux_v1.9.1+hotfix.6-stable.tar.xz";
    sha256 = "066rkw16ik6izdvx24pr8hljd9nshb7bl89r25ndf7jnrq656zxn";
  };

  buildInputs = [ git curl unzip which xz ];

  phases = [ "unpackPhase" "patchPhase" "fixupPhase" "buildPhase" "installPhase" ];

  patchPhase = ''
    HOME=$PWD
    #because flutter's analytics touches home dir on every run, including the ones during build

    sed -i 's/"$PUB" upgrade/"$PUB" upgrade --offline/' ./bin/flutter
    #because flutter self updates itself every run but we dont have network in build phase

    sed -i "s/fs.file(fs.path.join(flutterRoot, 'bin', 'cache'/fs.file(fs.path.join(platform.environment['HOME'], '.cache', 'flutter'/" ./packages/flutter_tools/lib/src/cache.dart 
    #because flutter touches a lockfile every run and this cannot be in nix profile

    sed -i "s/await FlutterVersion.instance.ensureVersionFile()/\/\/&/" ./packages/flutter_tools/lib/src/runner/flutter_command_runner.dart
    #because flutter rewrites version file every run
  '';

  fixupPhase = ''
    patchShebangs --build ./bin/
    find ./bin/ -executable -type f -exec patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) {} \;
  '';
  
  buildPhase = ''
    mkdir -p $HOME/.cache/flutter

    rm ./bin/cache/flutter_tools.stamp
    rm ./bin/cache/flutter_tools.snapshot

    ./bin/flutter --version
    #rebuild flutter_tools after we deleted snapshot and applied patches

    sed -i 's/(upgrade_flutter) 3< "$PROG_NAME"/#&/' ./bin/flutter
    #disable flutter self update/fix because nix profile is read only and there is no point, also it tries to create a lockfile

    echo ${version} >> ./version
  '';

  installPhase = ''
    mkdir $out
    cp -r . $out
  '';
}
```
One thing to note is that the source has to be `storage.googleapis.com` and not a github clone. Because the flutter github clone needs additional downloads (the dart sdk, skia engine etc.) in order to be the full flutter sdk.
The files served by google on their web site are bundles and already have all these components included. And more importantly it also includes a pub-cache dir which includes a copy of every library used by the flutter tools themselves. We can then use this local cache to rebuild flutter tools in the build phase. Without accessing network.

The instructions to compile this tar package is [on their wiki](https://github.com/flutter/flutter/wiki/Flutter-Installation-Bundles). But since there is no network access during the build phase, we cannot depend on the flutter tools to download its own dependencies.

After the lockfile sed, I found that there is another file called `version` which is written to every run.
I had to sed the source files again to comment out a single line. And we instead manually write to that file during build.

After a successful build, I installed this to my local profile and had to `mkdir -p .cache/flutter` on my home dir. (because I didnt know how to do this in the derivation).

`flutter doctor` detected android studio by itself, but crashed after it tried to get `java -version` in  android studio's nix profile. I tried `flutter doctor` in android-studios terminal and it ran and complained about missing SDK. This is some nix magic that is beyond me but I'm guessing this has to do with the way android studio itself if packaged in nix. With FHSUserEnv and whatnot.

After setting `ANDROID_HOME` I got my first successful flutter doctor message.

Finally I tried `flutter packages get` and it is failing after trying to get packages.
`flutter packages get --verbose` tells me that the dart's pub tool is failing with a handshake exception. I'm guessing we're close and with a correct patch to flutters dart or pub, it will actually work.

Flutter's dart lives in `/bin/cache/dart-sdk/bin/dart` if anyone knows how to fix it.
