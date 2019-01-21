From: "OlivierMarty" <OlivierMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/duplicity: init
Date: Mon, 21 Jan 2019 17:17:48 +0000
Message-ID: <53463.rc249529544@nixpkgs.nixlore.dev>
In-Reply-To: <53463.rc245870769@nixpkgs.nixlore.dev>
References: <53463@nixpkgs.nixlore.dev> <53463.rc245870769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53463#discussion_r249529544
X-GitHub-Login: OlivierMarty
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

Thanks for the review.

I think that duplicity is expected to run as root, otherwise non world readable files would not be backed up.
What do you think?

I can still use other interesting options, such as StateDirectory.
