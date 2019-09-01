From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Sun, 01 Sep 2019 06:00:09 +0000
Message-ID: <66601.rc319744564@nixpkgs.nixlore.dev>
In-Reply-To: <66601.r282328798@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev> <66601.r282328798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#discussion_r319744564
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -583,9 +585,43 @@ self: super:
> [...]
> +          (fetchpatch {
> +            url = "https://gitlab.freedesktop.org/xorg/xserver/commit/b4231d69028adc8123801a7552b40a15ea928d1b.patch";
> +            sha256 = "1qxwjs007jg4ahcvi0s52sq869l07ycd0qkjx1ckspiy1ab28j1m";
> +          })
> +
> +          (fetchpatch {
> +            url = "https://gitlab.freedesktop.org/xorg/xserver/commit/7c3f316d07753e3b3a6d23e629ce8e944820c225.patch";
> +            sha256 = "1p17p00xlc9wshr7xqqz2064p88axfrjwfld68hakrzivil4awbp";

hash mismatch in fixed-output derivation '/nix/store/vi1hjpz012fr6risfc1cnqfhw4ryks5d-7c3f316d07753e3b3a6d23e629ce8e944820c225.patch':
  wanted: sha256:1p17p00xlc9wshr7xqqz2064p88axfrjwfld68hakrzivil4awbp
  got:    sha256:19199ynzxhx13m6rb0ni9d4rrv19d5ymvlspd35dh0yidhmipafz
