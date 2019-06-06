From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.opium: init at 0.17.1
Date: Thu, 06 Jun 2019 17:03:47 +0000
Message-ID: <62455.rc291281605@nixpkgs.nixlore.dev>
In-Reply-To: <62455.patch.bfe356d6f594@nixpkgs.nixlore.dev>
References: <62455@nixpkgs.nixlore.dev> <62455.patch.bfe356d6f594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62455#discussion_r291281605
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/hmap/default.nix b/pkgs/development/ocaml-modules/hmap/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    runHook preCheck
> +    ${topkg.run} build --tests true
> +    ${topkg.run} test
> +    runHook postCheck
> +  '';
> +
> +  meta = {
> +		description = "Hmap provides heterogeneous value maps for OCaml";

Descriptions shouldn't start with the package name
