From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linux: enable support for iGVT-g VGPU
Date: Fri, 25 May 2018 18:29:22 +0000
Message-ID: <40242.rc190975876@nixpkgs.nixlore.dev>
In-Reply-To: <40242.patch.a3e239ac6233@nixpkgs.nixlore.dev>
References: <40242@nixpkgs.nixlore.dev> <40242.patch.a3e239ac6233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40242#discussion_r190975876
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/kvmgt.nix b/nixos/modules/virtualisation/kvmgt.nix
> @@ -0,0 +1,58 @@
> [...]
> +  options = {
> +    virtualisation.kvmgt = {
> +      enable = mkEnableOption "KVMGT (iGVT-g) VGPU support.";
> +      # multi GPU support is under the question
> +      device = mkOption {
> +        type = types.string;
> +        default = "0000:00:02.0";
> +        description = "PCI ID of graphics card.";

Would be extremely cool if this description showed how to get that PCI ID. Otherwise one have to resort to google...
