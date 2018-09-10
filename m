From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: add bazel_jdk10 variant
Date: Mon, 10 Sep 2018 14:05:48 +0000
Message-ID: <46465.rc216334325@nixpkgs.nixlore.dev>
In-Reply-To: <46465.rc216332869@nixpkgs.nixlore.dev>
References: <46465@nixpkgs.nixlore.dev> <46465.rc216332869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46465#discussion_r216334325
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -190,7 +192,7 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>      mkdir -p $out/bin
>      mv output/bazel $out/bin
> -    wrapProgram "$out/bin/bazel" --set JAVA_HOME "${jdk}"
> +    wrapProgram "$out/bin/bazel" --set JAVA_HOME "${runJdk}"

JAVA_HOME is also set by the nix-shell itself:

```
$ nix-shell -p jdk --command 'echo $JAVA_HOME'
/nix/store/6ickqcxhghnlabk0hfzkmlz8za945dk3-openjdk-8u181b13/lib/openjdk
```

```
nix-shell -p jdk10 --command 'echo $JAVA_HOME'
these paths will be fetched (193.76 MiB download, 457.07 MiB unpacked):
  /nix/store/d13mqf9gqqs52c8wv4s07rczvn3iqh46-openjdk-10.0.2-b13-jre
  /nix/store/wdm57lny0nwhwfgwk0rgv6d606bv9m1d-openjdk-10.0.2-b13
copying path '/nix/store/d13mqf9gqqs52c8wv4s07rczvn3iqh46-openjdk-10.0.2-b13-jre' from 'https://cache.nixos.org'...
copying path '/nix/store/wdm57lny0nwhwfgwk0rgv6d606bv9m1d-openjdk-10.0.2-b13' from 'https://cache.nixos.org'...
bash: /run/user/1000/env-vars: cannot overwrite existing file
/nix/store/wdm57lny0nwhwfgwk0rgv6d606bv9m1d-openjdk-10.0.2-b13/lib/openjdk
```
