From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lidarr: init at 0.3.1.471
Date: Sun, 09 Sep 2018 15:59:38 +0000
Message-ID: <46416.rc216161328@nixpkgs.nixlore.dev>
In-Reply-To: <46416.patch.1ba5e233879f@nixpkgs.nixlore.dev>
References: <46416@nixpkgs.nixlore.dev> <46416.patch.1ba5e233879f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46416#discussion_r216161328
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/lidarr.nix b/nixos/modules/services/misc/lidarr.nix
> @@ -0,0 +1,47 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      preStart = ''
> +        test -d /var/lib/lidarr/ || {
> +          echo "Creating lidarr data directory in /var/lib/lidarr/"
> +          mkdir -p /var/lib/lidarr/
> +        }
> +        chown -R lidarr:lidarr /var/lib/lidarr/
> +        chmod 0700 /var/lib/lidarr/

Alternatively you can use 
```
serviceConfig.StateDirectory=lidarr";
serviceConfig.StateDirectoryMode="0700";
```
see `man systemd.exec`
