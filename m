From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmsxx and pykms: init at 2017-10-03
Date: Mon, 09 Oct 2017 18:52:42 +0000
Message-ID: <30167.rc143549663@nixpkgs.nixlore.dev>
In-Reply-To: <30167.rc143326510@nixpkgs.nixlore.dev>
References: <30167@nixpkgs.nixlore.dev> <30167.rc143326510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30167#discussion_r143549663
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kmsxx/default.nix b/pkgs/development/libraries/kmsxx/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  cmakeFlags = stdenv.lib.optionalString (pythonBindings == null) [ "-DKMSXX_ENABLE_PYTHON=OFF" ];
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];
> +  buildInputs = [ libdrm ] ++ stdenv.lib.optional (pythonBindings != null) pythonBindings;
> +

@FRidh Sorry, don't understand. You said we should build python bindings in any case.
