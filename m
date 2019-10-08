From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] criterion: init at 2.3.3
Date: Tue, 08 Oct 2019 23:54:06 +0000
Message-ID: <70403.rc332781643@nixpkgs.nixlore.dev>
In-Reply-To: <70403.patch.b76e290d8038@nixpkgs.nixlore.dev>
References: <70403@nixpkgs.nixlore.dev> <70403.patch.b76e290d8038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70403#discussion_r332781643
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boxfort/default.nix b/pkgs/development/libraries/boxfort/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  nativeBuildInputs = [ cmake pkgconfig gettext libcsptr dyncall nanomsg ];
> +
> +  cmakeFlags = [ "-DBXF_TESTS=OFF" "-DBXF_SAMPLES=OFF" "-DBXF_FORK_RESILIENCE=OFF" ];
> +  doCheck = false;

Why is it that the checks fail?
