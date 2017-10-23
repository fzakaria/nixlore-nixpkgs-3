From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pysc2: init at 1.2
Date: Mon, 23 Oct 2017 20:50:29 +0000
Message-ID: <30552.rc146389871@nixpkgs.nixlore.dev>
In-Reply-To: <30552.rc146360120@nixpkgs.nixlore.dev>
References: <30552@nixpkgs.nixlore.dev> <30552.rc146360120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30552#discussion_r146389871
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysc2/default.nix b/pkgs/development/python-modules/pysc2/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    for f in "$out"/bin/* ; do
> +      wrapProgram $f \
> +        --set SC2PATH "${sc2-headless}"
> +    done
> +  '';

Thanks for that. When I looked at the library aspect of the package it did not occur to me that someone could want to launch the environment in their own code instead of invoking one of the bin scripts with their agent as an argument. I've updated it to apply a patch that enables us to substitute the correct path and also cleans up their LD_LIBRARY_PATH manipulations since they aren't necessary in nix.
