From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elpi: 1.4.1 -> 1.6.0, and coq-elpi
Date: Tue, 06 Aug 2019 09:58:45 +0000
Message-ID: <66183.rc310980571@nixpkgs.nixlore.dev>
In-Reply-To: <66183.patch.0f65cc585095@nixpkgs.nixlore.dev>
References: <66183@nixpkgs.nixlore.dev> <66183.patch.0f65cc585095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66183#discussion_r310980571
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coq-elpi/default.nix b/pkgs/development/coq-modules/coq-elpi/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  buildInputs = [ocaml] ++ (with ocamlPackages; [findlib elpi]);
> +
> +  installFlags = "COQLIB=$(out)/lib/coq/${coq.coq-version}/";
> +  propagatedBuildInputs = [ coq ];
> +
> +  meta = {
> +    description = "Coq plugin embedding ELPI.";
> +    maintainers = [ stdenv.lib.maintainers.vbgl ];

Please ask before doing so. Usually the author of the package puts is own name here.
