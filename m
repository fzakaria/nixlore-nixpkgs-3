From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.opium: init at 0.17.1
Date: Sun, 09 Jun 2019 13:51:05 +0000
Message-ID: <62455.rc291837710@nixpkgs.nixlore.dev>
In-Reply-To: <62455.rc291281004@nixpkgs.nixlore.dev>
References: <62455@nixpkgs.nixlore.dev> <62455.rc291281004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62455#discussion_r291837710
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/opium/default.nix b/pkgs/development/ocaml-modules/opium/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, stringext
> +
> +, alcotest
> +}:
> +
> +buildDunePackage rec {
> +	pname = "opium";
> +	inherit (opium_kernel) version src meta minimumOCamlVersion;

It's just how upstream has organized things. Following examples like [cohttp](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ocaml-modules/cohttp/lwt-unix.nix) where a single source is used in multiple derivations.
