From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] irker: init at 2017-02-12
Date: Thu, 16 Mar 2017 21:46:07 +0000
Message-ID: <23963.rc106539577@nixpkgs.nixlore.dev>
In-Reply-To: <23963.rc106539143@nixpkgs.nixlore.dev>
References: <23963@nixpkgs.nixlore.dev> <23963.rc106539143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23963#discussion_r106539577
X-GitHub-Login: joachifm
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

If `uid` is `null` it should assign a uid on system activation.
