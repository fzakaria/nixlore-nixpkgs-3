From: "Mrmaxmeier" <Mrmaxmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thelounge: init at 3.0.1
Date: Tue, 09 Jul 2019 19:51:45 +0000
Message-ID: <51947.rc301764567@nixpkgs.nixlore.dev>
In-Reply-To: <51947.rc301742629@nixpkgs.nixlore.dev>
References: <51947@nixpkgs.nixlore.dev> <51947.rc301742629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51947#discussion_r301764567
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

This is essentially a hint towards a service running as this user right?
I don't see any reason to assign specific UID ranges aside from a distinction between services / real users.

Is the size of the system user range a concern here?
