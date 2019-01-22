From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/duplicity: init
Date: Tue, 22 Jan 2019 14:38:57 +0000
Message-ID: <53463.rc249805244@nixpkgs.nixlore.dev>
In-Reply-To: <53463.rc245870769@nixpkgs.nixlore.dev>
References: <53463@nixpkgs.nixlore.dev> <53463.rc245870769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53463#discussion_r249805244
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/duplicity.nix b/nixos/modules/services/backup/duplicity.nix
> @@ -0,0 +1,99 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.duplicity = {
> +      description = "Backup files with duplicity.";
> +      script =

Ah yeah, good point. These options can still be applied when the user is root though, so even though it might need to run as root, we can lock it out of the things it shouldn't see (and deny it to write anything).
