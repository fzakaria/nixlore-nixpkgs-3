From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pysc2: init at 1.2
Date: Mon, 23 Oct 2017 18:52:53 +0000
Message-ID: <30552.rc146360120@nixpkgs.nixlore.dev>
In-Reply-To: <30552.patch.6a70e7f7c84e@nixpkgs.nixlore.dev>
References: <30552@nixpkgs.nixlore.dev> <30552.patch.6a70e7f7c84e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30552#discussion_r146360120
X-GitHub-Login: FRidh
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

It won't be able to find `sc2` when you use this package as a library and you try to import this package. If this should be supported (and considering you wrote it can be used as a library I think that's the case), then instead of wrapping the executables the path to `sc2` should be hardcoded, e.g. here https://github.com/deepmind/pysc2/blob/c8ad5e8fdc0fff5549c575abea9acbf11d903fe0/pysc2/run_configs/platforms.py#L122
