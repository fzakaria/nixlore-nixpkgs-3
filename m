From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] incron: init at 0.5.12
Date: Fri, 31 Aug 2018 02:12:52 +0000
Message-ID: <45638.rc214229057@nixpkgs.nixlore.dev>
In-Reply-To: <45638.patch.9b12db692854@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev> <45638.patch.9b12db692854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638#discussion_r214229057
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/incron.nix b/nixos/modules/services/monitoring/incron.nix
> @@ -0,0 +1,102 @@
> [...]
> +    environment.systemPackages = [ pkgs.incron ];
> +
> +    security.wrappers.incrontab.source = "${pkgs.incron}/bin/incrontab";
> +
> +    # incron won't read symlinks
> +    environment.etc."incron.d/system" = {
> +      mode = "0444";
> +      text = "${cfg.systab}";

This is already a string, no need to use double quotes.
