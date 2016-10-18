From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rename keepassx2-http to keepassx-reboot
Date: Tue, 18 Oct 2016 17:49:45 +0000
Message-ID: <19638.rc83911683@nixpkgs.nixlore.dev>
In-Reply-To: <19638.rc83793753@nixpkgs.nixlore.dev>
References: <19638@nixpkgs.nixlore.dev> <19638.rc83793753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19638#discussion_r83911683
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepassx/reboot.nix b/pkgs/applications/misc/keepassx/reboot.nix
> @@ -1,23 +1,23 @@
>  { stdenv, fetchFromGitHub, cmake, libgcrypt, qt5, zlib, libmicrohttpd, libXtst }:
>  
>  stdenv.mkDerivation rec {
> -  name = "keepassx2-http-unstable-${version}";
> -  version = "2016-05-27";
> +  name = "keepassx-reboot-${version}";
> +  version = "2.0.3-http";

@s1lvester @jonafato actually things seem to be fine now as far as the parser is concerned:

```
$ nix-env -iA nixos.nix-repl

$ nix-repl
Welcome to Nix version 1.11.4. Type :? for help.

nix-repl> builtins.parseDrvName "keepassx-reboot-2.0.3-http"
{ name = "keepassx-reboot"; version = "2.0.3-http"; }

nix-repl> builtins.compareVersions "2.0.3-http" "2.0.3-http"
0

nix-repl> builtins.compareVersions "2.0.3-http" "2.0.4-http"
-1

nix-repl> builtins.compareVersions "2.0.4-http" "2.0.3-http"
1
```

Not sure about the conventions though...

p.s. There still problems when transitioning between formats:

```
nix-repl> nix-repl> builtins.compareVersions "2.0.4-http" "2.0.4"
1

nix-repl> builtins.compareVersions "2.0.4" "2.0.4-http"
-1

nix-repl> builtins.compareVersions "2.0.4" "2.0.6-http"
-1

nix-repl> builtins.compareVersions "2.0.4-http" "2.0.6"
-1
```

So those probably keep the conventions as is.
