From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brillo: init at 1.4.8
Date: Sun, 14 Apr 2019 02:22:31 +0000
Message-ID: <58173.rc275138242@nixpkgs.nixlore.dev>
In-Reply-To: <58173.patch.277909caba95@nixpkgs.nixlore.dev>
References: <58173@nixpkgs.nixlore.dev> <58173.patch.277909caba95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58173#discussion_r275138242
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/brillo.nix b/nixos/modules/hardware/brillo.nix
> @@ -0,0 +1,27 @@
> [...]
> +with lib;
> +let
> +  cfg = config.hardware.brillo;
> +in
> +{
> +  options = {
> +    hardware.brillo = {
> +      enable = mkOption {

```
enable = mkEnableOption ''
  Enable brillo in userspace.
  This will allow brightness control from users in the video group.
'';
```
