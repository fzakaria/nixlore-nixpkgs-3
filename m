From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thelounge: init at 3.0.1
Date: Wed, 10 Jul 2019 11:31:39 +0000
Message-ID: <51947.rc302016805@nixpkgs.nixlore.dev>
In-Reply-To: <51947.rc301742629@nixpkgs.nixlore.dev>
References: <51947@nixpkgs.nixlore.dev> <51947.rc301742629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51947#discussion_r302016805
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
> @@ -0,0 +1,76 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    users.users.thelounge = {
> +      description = "thelounge service user";
> +      group = "thelounge";
> +      isSystemUser = true;

Although actually, this 100 uid limit is only a problem if a user enables more than 100 `isSystemUser` services for a NixOS machine.
