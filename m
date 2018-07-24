From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cplex: init at 12.8
Date: Tue, 24 Jul 2018 21:54:22 +0000
Message-ID: <44029.rc204924116@nixpkgs.nixlore.dev>
In-Reply-To: <44029.patch.7aa1e37b2e64@nixpkgs.nixlore.dev>
References: <44029@nixpkgs.nixlore.dev> <44029.patch.7aa1e37b2e64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44029#discussion_r204924116
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/cplex/default.nix b/pkgs/applications/science/math/cplex/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    '';
> +    sha256 = "ce8a597a11c73a0a3d49f3fa82930c47b6ac2adf7bc6779ad197ff0355023838";
> +  };
> +
> +  nativeBuildInputs = [ coreutils makeWrapper ];
> +  buildInputs = [ openjdk gtk2 xorg.libXtst glibcLocales ];
> +
> +  phases = "installPhase";

Don't assign phases directly, instead assign the parts of the script the role they have: The first `sed` is patchPhase, the `sh` buildPhase, put the `ln`'s in installPhase and the `patchelf`/`wrapProgram` in fixupPhase.
