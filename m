From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] incron: init at 0.5.12
Date: Fri, 31 Aug 2018 02:12:05 +0000
Message-ID: <45638.rc214228976@nixpkgs.nixlore.dev>
In-Reply-To: <45638.patch.9b12db692854@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev> <45638.patch.9b12db692854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638#discussion_r214228976
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/incron.nix b/nixos/modules/services/monitoring/incron.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    assertions = [
> +      { assertion = cfg.allow != null -> cfg.deny == null;
> +        message = "If `services.incron.allow` is set then `services.incron.deny` will be ignored.";

Maybe use `warnings` instead of `assertions` then?
