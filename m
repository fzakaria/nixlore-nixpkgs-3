From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: enable overriding configuration.nix
Date: Thu, 08 Aug 2019 13:49:37 +0000
Message-ID: <66327.rc312045228@nixpkgs.nixlore.dev>
In-Reply-To: <66327.rc312034366@nixpkgs.nixlore.dev>
References: <66327@nixpkgs.nixlore.dev> <66327.rc312034366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66327#discussion_r312045228
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -61,8 +64,111 @@ in
> [...]
> +        #   extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
> +        # };
> +
> +        # This value determines the NixOS release with which your system is to be
> +        # compatible, in order to avoid breaking some software such as database
> +        # servers. You should change this only after NixOS release notes say you
> +        # should.
> +        system.stateVersion = "''${\(qw(@release@))}"; # Did you read the comment?

Well in my original commit there were actually already two substitutions going on. Now it's back to a single `substituteAll` call as before.
