From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/spacecookie: init
Date: Mon, 09 Dec 2019 21:38:47 +0000
Message-ID: <75103.rc355698892@nixpkgs.nixlore.dev>
In-Reply-To: <75103.rc355144972@nixpkgs.nixlore.dev>
References: <75103@nixpkgs.nixlore.dev> <75103.rc355144972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75103#discussion_r355698892
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/spacecookie.nix b/nixos/modules/services/networking/spacecookie.nix
> @@ -0,0 +1,87 @@
> [...]
> +        group = defaultUser;
> +      };
> +    };
> +
> +    users.groups = mkIf (cfg.user == defaultUser) {
> +      ${defaultUser} = {};
> +    };
> +  };

This should work fine, most of the `ProtectSystem` stuff is for `/usr/` and `/etc` really…

PTAL at https://www.freedesktop.org/software/systemd/man/systemd.exec.html#Sandboxing.
