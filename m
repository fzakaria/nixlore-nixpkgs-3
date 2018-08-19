From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fusiondirectory: Init at 1.2.3
Date: Sun, 19 Aug 2018 17:37:33 +0000
Message-ID: <44629.rc211109737@nixpkgs.nixlore.dev>
In-Reply-To: <44629.rc211098556@nixpkgs.nixlore.dev>
References: <44629@nixpkgs.nixlore.dev> <44629.rc211098556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44629#discussion_r211109737
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/fusiondirectory/default.nix b/pkgs/servers/fusiondirectory/default.nix
> @@ -0,0 +1,129 @@
> [...]
> +    # Path to fusiondirectory.auth
> +    sed -i "s:CACHE_DIR:'/var/spool/fusiondirectory/':g" fusiondirectory/setup/class_setupStepWelcome.inc
> +
> +    # Plugin installation
> +    sed 's/@@plugins@@/"${lib.concatStringsSep "\", \"" plugins}"/g' '${./setup-plugins.patch}' > setup-plugins.patch
> +  '';
> +
> +  patches = [ "setup-plugins.patch" ];

To elaborate, I'd find it more intuitive if the patch was applied via the standard patch phase and the requisite substitutions performed in `postPatch`. You could reasonably argue that it works out to the same thing, but there is value in uniformity & sticking to the standard phases as much as possible. I at least am hesitant to merge stuff if I have to spend time trying to figure out how the recipe deviates from the standard boilerplate stuff, absent a clear rationale.
