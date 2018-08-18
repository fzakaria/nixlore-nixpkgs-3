From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: make configurable, can whitelist applications
Date: Sat, 18 Aug 2018 15:29:15 +0000
Message-ID: <45306.rc211078946@nixpkgs.nixlore.dev>
In-Reply-To: <45306.rc211077339@nixpkgs.nixlore.dev>
References: <45306@nixpkgs.nixlore.dev> <45306.rc211077339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45306#discussion_r211078946
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -61,6 +88,106 @@ in
>          wantedBy = [ "default.target" ];
>        };
>      };
> +
> +    environment.etc."geoclue/geoclue.conf".text = ''
> +    # Configuration file for Geoclue

It is mainly about the things already in the text. For example, someone might want to switch to google services or other provider. Or change their leaderboard name.
