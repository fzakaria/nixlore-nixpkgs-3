From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Sun, 23 Aug 2020 17:58:05 +0000
Message-ID: <49413.rc475247403@nixpkgs.nixlore.dev>
In-Reply-To: <49413.r473030754@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.r473030754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r475247403
X-GitHub-Login: infinisil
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

I'm not sure if this is a good idea, this here is IFD, meaning it needs to build `pkgs.epgstation.src` before it can fully evaluate the NixOS config. For nixpkgs packages this is not allowed, though for NixOS modules it might not need to be this strict. Maybe consider inlining the same config instead.
