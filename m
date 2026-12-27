From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htp: init at 1.19
Date: Sun, 27 Dec 2026 22:47:32 +0000
Message-ID: <608082.rc5068883881@nixpkgs.nixlore.dev>
In-Reply-To: <608082.patch.894254a64cef@nixpkgs.nixlore.dev>
References: <608082@nixpkgs.nixlore.dev> <608082.patch.894254a64cef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608082#discussion_r5068883881
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227224732.aUTrlR7lFWxN8oYNUOkks0-z5kF1MhBBykxzx-CsJtg@z>

> diff --git a/pkgs/by-name/ht/htp/package.nix b/pkgs/by-name/ht/htp/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  enableParallelBuilding = true;
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    make -j$NIX_BUILD_CORES src/htp

Is it really needed if you add the sourceRoot attribute ?
