From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openlist: init
Date: Tue, 01 Dec 2026 12:58:41 +0000
Message-ID: <543514.rc4754439071@nixpkgs.nixlore.dev>
In-Reply-To: <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
References: <543514@nixpkgs.nixlore.dev> <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543514#discussion_r4754439071
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201125841.hElCCML0RaWsR_mwwmJjAx91CtcpSjZfa8DC6LhUuX8@z>

> diff --git a/nixos/modules/services/web-apps/openlist.nix b/nixos/modules/services/web-apps/openlist.nix
> @@ -0,0 +1,343 @@
> [...]
> +
> +      package = lib.mkPackageOption pkgs "openlist" { };
> +
> +      extraPackages = lib.mkOption {
> +        type = lib.types.listOf lib.types.package;
> +        default = [ ];
> +        example = lib.literalExpression "[ pkgs.ffmpeg-headless ]";
> +        description = "Additional packages to add to the service's PATH environment variable. For video thumbnail support, add pkgs.ffmpeg-headless.";

nit: wrap `PATH` and `pkgs.ffmpeg-headless` in backticks for option docs formatting:

```suggestion
        description = "Additional packages to add to the service's `PATH` environment variable. For video thumbnail support, add `pkgs.ffmpeg-headless`.";
```
