From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mousetweaks: init at 3.32.0
Date: Wed, 24 Apr 2019 19:38:58 +0000
Message-ID: <60176.rc278286074@nixpkgs.nixlore.dev>
In-Reply-To: <60176.patch.08588e7c3fac@nixpkgs.nixlore.dev>
References: <60176@nixpkgs.nixlore.dev> <60176.patch.08588e7c3fac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60176#discussion_r278286074
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/mousetweaks/default.nix b/pkgs/applications/accessibility/mousetweaks/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    libX11 libXtst libXfixes libXcursor
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram "$out/bin/mousetweaks" \
> +      --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH:$out/share/gsettings-schemas/${pname}-${version}"
> +  '';
> +

Please add `updateScript`:

https://github.com/NixOS/nixpkgs/blob/5654a3d968b4bcb2a718537711eb2ed2cb418a8f/pkgs/applications/misc/orca/default.nix#L51-L55

#36150
