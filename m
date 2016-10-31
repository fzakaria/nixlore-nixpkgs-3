From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders.nix: add writeShellScriptBin builder
Date: Mon, 31 Oct 2016 18:56:31 +0000
Message-ID: <19050.rc85808499@nixpkgs.nixlore.dev>
In-Reply-To: <19050.patch.ac7f0df6c090@nixpkgs.nixlore.dev>
References: <19050@nixpkgs.nixlore.dev> <19050.patch.ac7f0df6c090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19050#discussion_r85808499
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -46,6 +46,18 @@ rec {
> [...]
> +      s = writeScriptBin name ''
> +        #!${stdenv.shell}
> +        ${text}
> +      '';
> +    in
> +      runCommand name {} ''
> +        ${stdenv.shell} -n ${s}/bin/${name}
> +        cp -v -r ${s} $out

I think this change is great!

Still, instead of making a copy of the verified script, I think it would be better to add a checkPhase to the writeTextFile function above.
