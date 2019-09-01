From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Sun, 01 Sep 2019 06:01:08 +0000
Message-ID: <66601.rc319744584@nixpkgs.nixlore.dev>
In-Reply-To: <66601.r282328798@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev> <66601.r282328798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#discussion_r319744584
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -583,9 +585,43 @@ self: super:
> [...]
>          '';
> +        patches = [
> +          # NVIDIA PRIME Render Offload patchset
> +          # Should be upstream by 1.21
> +          # http://download.nvidia.com/XFree86/Linux-x86_64/435.17/README/primerenderoffload.html
> +          (fetchpatch {
> +            url = "https://gitlab.freedesktop.org/xorg/xserver/commit/7f962c70b6d9c346477f23f6c15211e749110078.patch";
> +            sha256 = "196nzhw4wipz6a57j1k6wrp4j80z1fq4fpqhw3xcc1mb3yy24pf6";

hash mismatch in fixed-output derivation '/nix/store/0b213zw9h2q283jn3cvpi18qgz00mj6h-7f962c70b6d9c346477f23f6c15211e749110078.patch':
  wanted: sha256:196nzhw4wipz6a57j1k6wrp4j80z1fq4fpqhw3xcc1mb3yy24pf6
  got:    sha256:0qv844fj7hbwq9mvcdxra2a4g1sl45lz614w7dc7h0hvk17lgcf0
