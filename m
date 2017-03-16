From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] irker: init at 2017-02-12
Date: Thu, 16 Mar 2017 21:45:23 +0000
Message-ID: <23963.rc106539431@nixpkgs.nixlore.dev>
In-Reply-To: <23963.rc106539143@nixpkgs.nixlore.dev>
References: <23963@nixpkgs.nixlore.dev> <23963.rc106539143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23963#discussion_r106539431
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/irkerd.nix b/nixos/modules/services/misc/irkerd.nix
> @@ -0,0 +1,68 @@
> [...]
> +      };
> +    };
> +
> +    environment.systemPackages = [ pkgs.irker ];
> +
> +    users.extraUsers = singleton {
> +      name = "irkerd";
> +      uid = config.ids.uids.irkerd;

Because I didn't realize you could assign them dynamically, I was looking at other services as examples.  I'll look into dynamic, thanks!
