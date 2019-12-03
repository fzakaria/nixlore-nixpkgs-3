From: "teal77" <teal77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: flutter
Date: Tue, 03 Dec 2019 07:58:00 +0000
Message-ID: <36759.c561045667@nixpkgs.nixlore.dev>
In-Reply-To: <36759@nixpkgs.nixlore.dev>
References: <36759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36759#issuecomment-561045667
X-GitHub-Login: teal77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated
```
{ stdenv, fetchurl, git, makeWrapper}:

stdenv.mkDerivation rec {
  name = "flutter";
  version = "1.9.1+hotfix.6";
  src = fetchurl {
    url = "https://storage.googleapis.com/flutter_infra/releases/stable/linux/flutter_linux_v1.9.1+hotfix.6-stable.tar.xz";
    sha256 = "066rkw16ik6izdvx24pr8hljd9nshb7bl89r25ndf7jnrq656zxn";
  };

  buildInputs = [ git makeWrapper ];

  patchPhase = ''
    sed -i 's/"$PUB" upgrade/"$PUB" upgrade --offline/' ./bin/flutter
    #because flutter self updates itself every run but we dont have network in build phase

    sed -i "s/fs.file(fs.path.join(flutterRoot, 'bin', 'cache'/fs.file(fs.path.join(platform.environment['HOME'], '.cache', 'flutter'/" ./packages/flutter_tools/lib/src/cache.dart 
    #because flutter touches a lockfile every run and this cannot be in nix profile

    sed -i "s/await FlutterVersion.instance.ensureVersionFile()/\/\/&/" ./packages/flutter_tools/lib/src/runner/flutter_command_runner.dart
    #because flutter rewrites version file every run

    patchShebangs --build ./bin/
    find ./bin/ -executable -type f -exec patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) {} \;
  '';
  
  buildPhase = ''
    HOME=$PWD
    #because flutter's analytics touches home dir on every run, including the ones during build

    rm ./bin/cache/flutter_tools.stamp
    rm ./bin/cache/flutter_tools.snapshot

    mkdir -p $HOME/.cache/flutter
    ./bin/flutter --version
    #rebuild flutter_tools after we deleted snapshot and applied patches

    sed -i 's/(upgrade_flutter) 3< "$PROG_NAME"/#&/' ./bin/flutter
    #disable flutter self update/fix because nix profile is read only and there is no point, also it tries to create a lockfile

    echo ${version} >> ./version

    rm -r ./.pub-cache
  '';

  installPhase = ''
    mkdir $out
    cp -r . $out

    wrapProgram $out/bin/cache/dart-sdk/bin/pub --set DART_VM_OPTIONS "--root-certs-file=/etc/ssl/certs/ca-certificates.crt"
    wrapProgram $out/bin/flutter --set PUB_CACHE "\$HOME/.cache/pub"
  '';
}
```
Looks like dependencies other than git are not necessary. And we can remove the included .pub-cache after build to save a bit of disk space.
For setting `DART_VM_OPTIONS=--root-certs-file=/etc/ssl/certs/ca-certificates.crt` and `PUB_CACHE=$HOME/.cache/pub` we can use `wrapProgram` instead.
As for the lock-file directory I wonder if we can use /tmp ?
