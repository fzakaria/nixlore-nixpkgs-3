From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Unix-tools: Cleanup and more tweaks
Date: Wed, 11 Apr 2018 17:40:53 +0000
Message-ID: <38712.rc180839386@nixpkgs.nixlore.dev>
In-Reply-To: <38712.patch.50bdc5a6128a@nixpkgs.nixlore.dev>
References: <38712@nixpkgs.nixlore.dev> <38712.patch.50bdc5a6128a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38712#discussion_r180839386
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/unix-tools.nix b/pkgs/top-level/unix-tools.nix
> @@ -44,6 +44,13 @@ in rec {
>    eject = singleBinary "eject" {
>      linux = pkgs.utillinux;
>    };
> +  getconf = singleBinary "getconf" {
> +    linux = pkgs.musl-getconf;
> +    darwin = pkgs.darwin.system_cmds;
> +  };
> +  getent = singleBinary "getconf" {

This should be `"getent"`.

Also, the musl-getconf/musl-getent (or bsd-getent/bsd-getconf)
a) Don't build w/glibc currently due to use of `strlcpy`, which means as-is this breaks all the things :(.  We may be able to pull in libbsd or something to fix.
b) May not be appropriate for use with glibc, I cannot say.  It may be worthwhile to compare `getconf -a`, and investigate `getent` differences.  I don't know if these differences matter in practice/our usage or not.
