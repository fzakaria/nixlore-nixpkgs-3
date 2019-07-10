From: "Mrmaxmeier" <Mrmaxmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thelounge: init at 3.0.1
Date: Wed, 10 Jul 2019 08:40:13 +0000
Message-ID: <51947.rc301947783@nixpkgs.nixlore.dev>
In-Reply-To: <51947.rc301742629@nixpkgs.nixlore.dev>
References: <51947@nixpkgs.nixlore.dev> <51947.rc301742629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51947#discussion_r301947783
X-GitHub-Login: Mrmaxmeier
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

It turns out most services on my machine are in the <400 uid range. I've dropped the system user requirement.
