From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Thu, 06 Feb 2020 22:04:18 +0000
Message-ID: <79370.rc376108028@nixpkgs.nixlore.dev>
In-Reply-To: <79370.patch.6c9df40a4bc8@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev> <79370.patch.6c9df40a4bc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#discussion_r376108028
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
> @@ -43,14 +152,27 @@ in {
> [...]
>    config = mkIf (cfg.enable) {
> +
> +    assertions = let
> +      invalidOverlay = o: isNull o.dtsFile && isNull o.dtsText && isNull o.dtboFile;
> +    in lib.singleton {
> +      assertion = lib.all (o: !invalidOverlay o) cfg.overlays;
> +      message = ''
> +        deviceTree overlay needs one of dtsFile, dtsText or dtboFile set";

```suggestion
        deviceTree overlay needs one of dtsFile, dtsText or dtboFile set.
```
