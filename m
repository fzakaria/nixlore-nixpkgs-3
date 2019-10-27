From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minc2_simple: init at unstable-2019-11-12
Date: Sun, 27 Oct 2019 16:54:50 +0000
Message-ID: <72038.rc339352759@nixpkgs.nixlore.dev>
In-Reply-To: <72038.patch.708def3c76c8@nixpkgs.nixlore.dev>
References: <72038@nixpkgs.nixlore.dev> <72038.patch.708def3c76c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72038#discussion_r339352759
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/minc2-simple/default.nix b/pkgs/development/libraries/minc2-simple/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    cp ../src/*.h $out/include
> +    cp src/*.a src/*.so $out/lib
> +
> +    runHook postInstall
> +  '';
> +
> +  # tests don't actually run automatically, e.g., missing input files
> +  doCheck = false;

A medical imaging library does seem like the sort of package we should at least make an effort to enable the tests for...
