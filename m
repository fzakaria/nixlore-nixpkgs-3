From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Draft] teams: init at 1.2.00.32451
Date: Wed, 11 Dec 2019 22:59:38 +0000
Message-ID: <75525.rc356881290@nixpkgs.nixlore.dev>
In-Reply-To: <75525.patch.1ded18f73d13@nixpkgs.nixlore.dev>
References: <75525@nixpkgs.nixlore.dev> <75525.patch.1ded18f73d13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75525#discussion_r356881290
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams/default.nix b/pkgs/applications/networking/instant-messengers/teams/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    #chmod +x $out/opt/${binaryName}/${binaryName}
> +    #patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
> +    #    $out/opt/${binaryName}/${binaryName}
> +
> +    wrapProgram $out/share/${binaryName}/${binaryName} \
> +        "''${gappsWrapperArgs[@]}" \
> +        --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
> +

if gtk3, glib, and wrapGAppsHook are present in the proper *inputs, this is completely unnecessary.
`wrapGAppsHook` will wrap automatically, and `glib` setup-hook will collect gtk3's gsettings-schemas directed passed to wrapGAppsHook.
