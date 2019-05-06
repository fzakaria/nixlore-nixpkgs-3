From: "pukkamustard" <pukkamustard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/guix: init at 1.0.0
Date: Mon, 06 May 2019 10:47:09 +0000
Message-ID: <56430.rc281136554@nixpkgs.nixlore.dev>
In-Reply-To: <56430.rc280992074@nixpkgs.nixlore.dev>
References: <56430@nixpkgs.nixlore.dev> <56430.rc280992074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56430#discussion_r281136554
X-GitHub-Login: pukkamustard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/guix.nix b/nixos/modules/services/development/guix.nix
> @@ -0,0 +1,118 @@
> [...]
> +      };
> +      wantedBy = [ "multi-user.target" ];
> +    };
> +
> +    system.activationScripts.guix = ''
> +
> +      # copy initial /gnu/store
> +      if [ ! -d /gnu/store ]

Works! Even recommended by the [Guix manual](https://www.gnu.org/software/guix/manual/en/html_node/Binary-Installation.html#Binary-Installation):

>  Make the guix command available to other users on the machine, for instance with:
> `# mkdir -p /usr/local/bin`
> `# cd /usr/local/bin`
> `# ln -s /var/guix/profiles/per-user/root/current-guix/bin/guix`

See: https://github.com/NixOS/nixpkgs/pull/56430/commits/d95fa0394fdb606c8b33b5a58d862aa286d4902c
