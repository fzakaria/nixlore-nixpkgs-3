From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Fri, 30 Aug 2019 17:47:42 +0000
Message-ID: <65283.rc319615209@nixpkgs.nixlore.dev>
In-Reply-To: <65283.patch.f0d23b63432d@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.patch.f0d23b63432d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r319615209
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/x2goserver.nix b/nixos/modules/programs/x2goserver.nix
> @@ -0,0 +1,148 @@
> [...]
> +      "d /var/lib/x2go/db - x2go x2go - -"
> +      "d /var/lib/x2go/conf - x2go x2go - -"
> +      "d /run/x2go 0755 x2go x2go - -"
> +    ] ++
> +    # x2goclient sends SSH commands with preset PATH set to
> +    # "/usr/local/bin;/usr/bin;/bin". Since we cannot filter arbitrary ssh
> +    # commands, we have to make the following executables available.
> +    map (f: "L /usr/local/bin/${f} - - - - ${x2goserver}/bin/${f}") [

Should be `L+`, `L` doesn't override the link if one exists already. Same for the ones below.
