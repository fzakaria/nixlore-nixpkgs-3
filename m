From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] incron: init at 0.5.12
Date: Tue, 28 Aug 2018 23:08:21 +0000
Message-ID: <45638.rc213500594@nixpkgs.nixlore.dev>
In-Reply-To: <45638.patch.9b12db692854@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev> <45638.patch.9b12db692854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638#discussion_r213500594
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/incron.nix b/nixos/modules/services/monitoring/incron.nix
> @@ -0,0 +1,89 @@
> [...]
> +    environment.etc."incron.deny" = mkIf (cfg.deny != null) {
> +      text = "${concatStringsSep "\n" cfg.deny}";
> +    };
> +
> +    systemd.services.incron = {
> +      description = "File system events scheduler";
> +      wantedBy = [ "multi-user.target" ];
> +      path = [ config.system.path ];

This path is likely overbroad, and can enable accidental dependencies - e.g. if incron depends on `foo` being in path, which it is on your system and a test system, this will work, but on someone's minimal system, that might be missing.
