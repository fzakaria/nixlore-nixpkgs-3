From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: init at 0.96-33
Date: Tue, 17 Mar 2020 04:32:03 +0000
Message-ID: <82537.rc393439617@nixpkgs.nixlore.dev>
In-Reply-To: <82537.patch.415b3acf323d@nixpkgs.nixlore.dev>
References: <82537@nixpkgs.nixlore.dev> <82537.patch.415b3acf323d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82537#discussion_r393439617
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -0,0 +1,46 @@
> [...]
> +with lib;
> +
> +let cfg = config.services.tailscale;
> +in {
> +  meta.maintainers = with maintainers; [ danderson mbaillie ];
> +
> +  options.services.tailscale = {
> +    enable = mkEnableOption "Tailscale daemon";

```suggestion
    enable = mkEnableOption "Tailscale client daemon";
```
