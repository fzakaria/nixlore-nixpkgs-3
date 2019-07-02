From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.opium: init at 0.17.1
Date: Tue, 02 Jul 2019 09:56:25 +0000
Message-ID: <62455.rc299401769@nixpkgs.nixlore.dev>
In-Reply-To: <62455.patch.bfe356d6f594@nixpkgs.nixlore.dev>
References: <62455@nixpkgs.nixlore.dev> <62455.patch.bfe356d6f594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62455#discussion_r299401769
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/hmap/default.nix b/pkgs/development/ocaml-modules/hmap/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  inherit (topkg) buildPhase installPhase;
> +
> +  doCheck = true;
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    ${topkg.run} build --tests true

IIUC, this line belongs to the `buildPhase`
