From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] incron: init at 0.5.12
Date: Tue, 28 Aug 2018 23:01:29 +0000
Message-ID: <45638.rc213499436@nixpkgs.nixlore.dev>
In-Reply-To: <45638.patch.9b12db692854@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev> <45638.patch.9b12db692854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638#discussion_r213499436
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/incron.nix b/nixos/modules/services/monitoring/incron.nix
> @@ -0,0 +1,89 @@
> [...]
> +    environment.etc."incron.d/system" = {
> +      mode = "0444";
> +      text = "${cfg.systab}";
> +    };
> +    environment.etc."incron.allow" = mkIf (cfg.allow != null) {
> +      text = "${concatStringsSep "\n" cfg.allow}";
> +    };
> +    environment.etc."incron.deny" = mkIf (cfg.deny != null) {

You say in the docs that `incron.deny` is only consulted if `incron.allow` is not present, but you potentially create both here.

I think it might be good to assert inside this block that `cfg.allow == null` to avoid accidental misconfiguration.
