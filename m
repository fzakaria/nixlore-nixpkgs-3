From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add latexrun package
Date: Wed, 03 Apr 2019 16:14:33 +0000
Message-ID: <58939.rc271821931@nixpkgs.nixlore.dev>
In-Reply-To: <58939.rc271821667@nixpkgs.nixlore.dev>
References: <58939@nixpkgs.nixlore.dev> <58939.rc271821667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58939#discussion_r271821931
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/latexrun/default.nix b/pkgs/tools/typesetting/tex/latexrun/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenvNoCC, fetchFromGitHub, python3 }:
> +
> +stdenvNoCC.mkDerivation {
> +  name = "latexrun";

You need to set `version` attribute. In your case you will need to use `"unstable-YYYY-MM-DD"` as described in:
https://nixos.org/nixpkgs/manual/#sec-package-naming
