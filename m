From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zrythm: init at 0.8.252
Date: Fri, 24 Apr 2020 08:35:30 +0000
Message-ID: <85553.rc414397322@nixpkgs.nixlore.dev>
In-Reply-To: <85553.rc414396575@nixpkgs.nixlore.dev>
References: <85553@nixpkgs.nixlore.dev> <85553.rc414396575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85553#discussion_r414397322
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +  prePatch = ''
> +    # doesn't work:
> +    # patchShebangs resources/gen_gtk_resources_xml_wrap.sh
> +    substituteInPlace resources/gen_gtk_resources_xml_wrap.sh --replace "/usr/bin/env sh" "${bash}/bin/sh"
> +  '';
> +
> +  nativeBuildInputs = [ audec gtk3 wrapGAppsHook meson ninja cmake pkgconfig python3Packages.sphinx help2man python3 libxml2 ];

Also could you add a comment to libraries, why they are needed during build time? For example `gtk3 # needed for gtk-update-icon-cache`.
