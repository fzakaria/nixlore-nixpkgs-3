From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Sun, 01 Sep 2019 06:01:25 +0000
Message-ID: <66601.rc319744588@nixpkgs.nixlore.dev>
In-Reply-To: <66601.r282328798@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev> <66601.r282328798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#discussion_r319744588
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -583,9 +585,43 @@ self: super:
> [...]
> +          (fetchpatch {
> +            url = "https://gitlab.freedesktop.org/xorg/xserver/commit/56c0a71fdd94a008e5d746261f70a713c4767f93.patch";
> +            sha256 = "177cgpz4w5b46p5pa81p9fnyzqvsb4ji7yfnbkb8n3clw3mpp9iz";
> +          })
> +
> +          (fetchpatch {
> +            url = "https://gitlab.freedesktop.org/xorg/xserver/commit/b4231d69028adc8123801a7552b40a15ea928d1b.patch";
> +            sha256 = "1qxwjs007jg4ahcvi0s52sq869l07ycd0qkjx1ckspiy1ab28j1m";

hash mismatch in fixed-output derivation '/nix/store/3gy3np51491izlprggpvjm0jfsn3wnjl-b4231d69028adc8123801a7552b40a15ea928d1b.patch':
  wanted: sha256:1qxwjs007jg4ahcvi0s52sq869l07ycd0qkjx1ckspiy1ab28j1m
  got:    sha256:1qfkh8rd46s6418qdfyc3bhlvwrrxij1wgg28r478hyz57cama6d
