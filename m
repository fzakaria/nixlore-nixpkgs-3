From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdftag: init at 1.0.4
Date: Mon, 27 Aug 2018 11:28:00 +0000
Message-ID: <45666.rc212943962@nixpkgs.nixlore.dev>
In-Reply-To: <45666.patch.f3b308df565c@nixpkgs.nixlore.dev>
References: <45666@nixpkgs.nixlore.dev> <45666.patch.f3b308df565c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45666#discussion_r212943962
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pdftag/default.nix b/pkgs/tools/graphics/pdftag/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  nativeBuildInputs = [ pkgconfig meson ninja gtk3 poppler wrapGAppsHook ];
> +  buildInputs = [ vala ];
> +
> +  patchPhase = ''substituteInPlace meson.build \
> +    --replace "install_dir: '/usr" "install_dir: '$out"
> +  '';
> +
> +  preInstall = "mkdir -p $out/share/licenses/${pname}";

I think installing licenses is Debianism. Maybe asking upstream about disabling this might be even more important than changing the path.
