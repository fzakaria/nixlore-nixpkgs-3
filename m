From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thelounge: init at 3.0.1
Date: Wed, 10 Jul 2019 01:46:10 +0000
Message-ID: <51947.rc301857193@nixpkgs.nixlore.dev>
In-Reply-To: <51947.rc301742629@nixpkgs.nixlore.dev>
References: <51947@nixpkgs.nixlore.dev> <51947.rc301742629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51947#discussion_r301857193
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

I haven't thought of it this way, but I've never seen a service use this. And the range is indeed pretty limited, from 400 to 499: https://github.com/NixOS/nixpkgs/blob/def7d562e01430ab48f4ab84a6363bfdbe6e584a/nixos/modules/programs/shadow.nix#L13-L14

So I think it's best to not do that unless the service needs a uid below 1000 for some reason
