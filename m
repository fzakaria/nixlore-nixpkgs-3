From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radare2: 2.6.0 -> 2.7.0; radare2-cutter: 1.4 -> 1.5
Date: Thu, 12 Jul 2018 11:07:25 +0000
Message-ID: <43309.rc201995626@nixpkgs.nixlore.dev>
In-Reply-To: <43309.patch.1780e0e806fd@nixpkgs.nixlore.dev>
References: <43309@nixpkgs.nixlore.dev> <43309.patch.1780e0e806fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43309#discussion_r201995626
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/radare2-cutter/default.nix b/pkgs/development/tools/analysis/radare2-cutter/default.nix
> @@ -10,20 +10,45 @@
> [...]
> +    # Disable until can be looked at.
> +    "CUTTER_ENABLE_JUPYTER=false"
> +  ];
> +
> +  # Fix crash on startup in some situations
> +  postInstall = ''
> +    wrapProgram $out/bin/Cutter \
> +      --prefix QT_PLUGIN_PATH : ${qtbase.bin}/${qtbase.qtPluginPrefix} \

In nix qt plugins are read from the nix profile. Prefixing the qtbase sounds like a straight-forward idea. However I wonder if it has any side-effects if then other qt components are loaded from the nix profile with a slightly different version (do they have an internal not-stable ABI?)
