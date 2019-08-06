From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elpi: 1.4.1 -> 1.6.0, and coq-elpi
Date: Tue, 06 Aug 2019 11:13:33 +0000
Message-ID: <66183.rc311007644@nixpkgs.nixlore.dev>
In-Reply-To: <66183.rc310980571@nixpkgs.nixlore.dev>
References: <66183@nixpkgs.nixlore.dev> <66183.rc310980571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66183#discussion_r311007644
X-GitHub-Login: CohenCyril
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

Hi @vbgl! Would you like to be maintainer? What are the other options?
