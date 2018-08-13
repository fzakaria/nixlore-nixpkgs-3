From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra: 2017-11-21 -> 2018-08-07
Date: Mon, 13 Aug 2018 20:42:36 +0000
Message-ID: <44841.rc209751972@nixpkgs.nixlore.dev>
In-Reply-To: <44841.patch.7682c2fd61ca@nixpkgs.nixlore.dev>
References: <44841@nixpkgs.nixlore.dev> <44841.patch.7682c2fd61ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44841#discussion_r209751972
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hydra/default.nix b/nixos/tests/hydra/default.nix
> @@ -7,9 +7,8 @@ let
>       { trivial = builtins.derivation {
>           name = "trivial";
>           system = "x86_64-linux";
> -         PATH = coreutils;
> -         builder = shell;
> -         args = ["-c" "touch $out; exit 0"];
> +         builder = "/bin/sh";

Regarding what you said in the commit message, I think `/bin/sh` comes from the busybox package which is bind mounted at the build environment creation (and not from the VM `/bin/sh`).
