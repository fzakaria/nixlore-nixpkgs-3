From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/t3code: init
Date: Thu, 19 Nov 2026 15:36:37 +0000
Message-ID: <566470.rc4631031570@nixpkgs.nixlore.dev>
In-Reply-To: <566470.patch.c2f4f8000b35@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev> <566470.patch.c2f4f8000b35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#discussion_r4631031570
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261119153637.YJU3ZUQrfs3sDWMLaIEGAwlJ-jWhSFRK54CzxcBFgRQ@z>

> diff --git a/nixos/modules/services/web-apps/t3code.nix b/nixos/modules/services/web-apps/t3code.nix
> @@ -0,0 +1,92 @@
> [...]
> +  cfg = config.services.t3code;
> +in
> +{
> +  options.services.t3code = {
> +    enable = lib.mkEnableOption "T3 Code, a web GUI for coding agents";
> +
> +    package = lib.mkPackageOption pkgs "t3code" {
> +      example = "t3code.override { enableClaude = true; }";

```suggestion
      example = "pkgs.t3code.override { enableClaude = true; }";
```
