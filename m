From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdftag: init at 1.0.4
Date: Mon, 27 Aug 2018 11:25:30 +0000
Message-ID: <45666.rc212943460@nixpkgs.nixlore.dev>
In-Reply-To: <45666.patch.f3b308df565c@nixpkgs.nixlore.dev>
References: <45666@nixpkgs.nixlore.dev> <45666.patch.f3b308df565c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45666#discussion_r212943460
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pdftag/default.nix b/pkgs/tools/graphics/pdftag/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "17zk42h0n33b4p8fqlq2riqwcdi8y9m5n0ccydnk6a4x8rli97b3";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig meson ninja gtk3 poppler wrapGAppsHook ];
> +  buildInputs = [ vala ];
> +
> +  patchPhase = ''substituteInPlace meson.build \
> +    --replace "install_dir: '/usr" "install_dir: '$out"

Could you open a bug upstream about this and add a comment linking it here?
