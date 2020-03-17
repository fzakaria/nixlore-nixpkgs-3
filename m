From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: init at 0.96-33
Date: Tue, 17 Mar 2020 04:32:00 +0000
Message-ID: <82537.rc393439604@nixpkgs.nixlore.dev>
In-Reply-To: <82537.patch.415b3acf323d@nixpkgs.nixlore.dev>
References: <82537@nixpkgs.nixlore.dev> <82537.patch.415b3acf323d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82537#discussion_r393439604
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -0,0 +1,46 @@
> [...]
> +      default = 41641;
> +      description = "The port to listen on for tunnel traffic (0=autoselect).";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.tailscale = {
> +      description = "Tailscale daemon";

```suggestion
      description = "Tailscale client daemon";
```
