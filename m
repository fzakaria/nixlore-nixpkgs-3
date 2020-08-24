From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Mon, 24 Aug 2020 13:35:56 +0000
Message-ID: <49413.rc475603982@nixpkgs.nixlore.dev>
In-Reply-To: <49413.rc475247403@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.rc475247403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r475603982
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/epgstation.nix b/nixos/modules/services/video/epgstation.nix
> @@ -0,0 +1,335 @@
> [...]
> +      ${pkgs.mysql}/bin/mysql -e \
> +        "GRANT ALL ON ${cfg.database.name}.* TO ${username}@localhost IDENTIFIED by \"$DB_PASSWORD\";"
> +      touch /var/lib/epgstation/db-created
> +    fi
> +  '';
> +
> +  sampleConfigPath = "${pkgs.epgstation.src}/config/config.sample.json";
> +  sampleConfig = builtins.fromJSON (builtins.readFile sampleConfigPath);

I moved this to a separate script that generates the config outside of the NixOS module build process. The script is now called by  `generate.sh` used for bumping the package version.
