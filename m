From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunxi-tools: 20171130 -> 20181113
Date: Sun, 25 Nov 2018 16:51:46 +0000
Message-ID: <51007.rc236080990@nixpkgs.nixlore.dev>
In-Reply-To: <51007.rc236058980@nixpkgs.nixlore.dev>
References: <51007@nixpkgs.nixlore.dev> <51007.rc236058980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51007#discussion_r236080990
X-GitHub-Login: samueldr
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

I know that fact, but because of how `nix-env` handles version comparisons, I believe `unstable-yyyy-mm-dd` is always seen as older than `yyyymmdd`.

```
nix-repl> builtins.compareVersions "20181113" "20171234"
1

nix-repl> builtins.compareVersions "unstable-2018-11-13" "20171234"
-1
```

> `builtins.compareVersions` `s1` `s2`
> Compare two strings representing versions and return -1 if version `s1` is older than version `s2`, 0 if they are the same, and 1 if `s1` is newer than `s2`. The version comparison algorithm is the same as the one used by `nix-env -u`.

The idea here is to ensure end-users' software is upgraded. Not sure if there's a bigger issue to be tackled with regards to that existing discrepancy inside Nixpkgs.
