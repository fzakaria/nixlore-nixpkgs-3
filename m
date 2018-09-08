From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuntox: init at 0.0.8
Date: Sat, 08 Sep 2018 22:19:35 +0000
Message-ID: <32823.rc216142090@nixpkgs.nixlore.dev>
In-Reply-To: <32823.patch.683fd1dbfef5@nixpkgs.nixlore.dev>
References: <32823@nixpkgs.nixlore.dev> <32823.patch.683fd1dbfef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32823#discussion_r216142090
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tuntox.nix b/nixos/modules/services/networking/tuntox.nix
> @@ -0,0 +1,108 @@
> [...]
> +      } // optionalAttrs cfg.persistentId {
> +        ReadWriteDirectories = persistentIdDirectory;
> +      } // optionalAttrs (cfg.secret != null) {
> +        Environment = "TUNTOX_SHARED_SECRET=${cfg.secret}";
> +      };
> +
> +      preStart = ''
> +        mkdir -p ${persistentIdDirectory}

Instead of making the directory in a preStart you can do it in an activation script like in https://github.com/NixOS/nixpkgs/blob/b43c4d8b758a3965067b24f3796cdd532756a2ce/nixos/modules/services/web-apps/mattermost.nix#L165
