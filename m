From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wf-recorder: init at unstable-2019-03-12
Date: Thu, 14 Mar 2019 23:49:43 +0000
Message-ID: <57662.rc265807967@nixpkgs.nixlore.dev>
In-Reply-To: <57662.patch.bc9d5b7bef77@nixpkgs.nixlore.dev>
References: <57662@nixpkgs.nixlore.dev> <57662.patch.bc9d5b7bef77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57662#discussion_r265807967
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/wf-recorder/default.nix b/pkgs/applications/video/wf-recorder/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "e6ea77a2569c04975cab8655f5ad4dbcf86df1f5";
> +    sha256 = "1jhj5syzy8i8f9b3j4g12jmc5fcsiv4df9hgribdvw61v5pfz9g1";
> +  };
> +
> +  nativeBuildInputs = [ meson ninja pkgconfig ];
> +  buildInputs = [ wayland wayland-protocols ffmpeg x264 ];
> +
> +  enableParallelBuilding = true;

Meson uses parallel building by default.
