From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunxi-tools: 20171130 -> 20181113
Date: Mon, 26 Nov 2018 11:07:52 +0000
Message-ID: <51007.rc236210090@nixpkgs.nixlore.dev>
In-Reply-To: <51007.rc236058980@nixpkgs.nixlore.dev>
References: <51007@nixpkgs.nixlore.dev> <51007.rc236058980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51007#discussion_r236210090
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sunxi-tools/default.nix b/pkgs/development/tools/sunxi-tools/default.nix
> @@ -1,13 +1,13 @@
>  { stdenv, fetchFromGitHub, pkgconfig, libusb, zlib }:
>  
>  stdenv.mkDerivation {
> -  name = "sunxi-tools-20171130";
> +  name = "sunxi-tools-20181113";

But `unstable` is going to be part of the pkg name, not the version part:

```nix
nix-repl> name = "pkg-unstable-20180101"
nix-repl> builtins.parseDrvName name
{ name = "pkg-unstable"; version = "20180101"; }
```

It will "break"  pkg upgrade not because of versions comparison but because of the name change.
I agree this "rule" of the manual comes from a good idea but raises some practical questions.

I later read @fpletz mentioning the idea of this rule was to allow maintaining two versions of a package (unstable and normal/stable). Which is sound too. But unclear in the manual.

For case like this when we fetch a non-release commit, maybe the `unstable` tag should come at the end of the version part as to not break version comparison logic?
```nix
nix-repl> name = "pkg-20180101-unstable"
nix-repl> builtins.parseDrvName name
{ name = "pkg"; version = "20180101-unstable"; }

nix-repl> builtins.compareVersions "2018-01-01-unstable" "2017-10-01"
1
```
