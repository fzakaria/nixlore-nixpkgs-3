From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add Emacs packages: apheleia, isearch-prop, isearch-plus
Date: Sun, 06 Jun 2021 02:19:57 +0000
Message-ID: <81061.rc646061339@nixpkgs.nixlore.dev>
In-Reply-To: <81061.rc528681952@nixpkgs.nixlore.dev>
References: <81061@nixpkgs.nixlore.dev> <81061.rc528681952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81061#discussion_r646061339
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/apheleia/default.nix b/pkgs/applications/editors/emacs-modes/apheleia/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  name = "apheleia";
> +
> +  src = fetchFromGitHub {
> +    owner = "raxod502";
> +    repo = "apheleia";
> +    rev = "3e342632b834a78f31ead48b94392e00dba1542c";

The latest rev of Apheleia has a fix for a fairly annoying bug (https://github.com/raxod502/apheleia/commit/f865c16), so I would prefer to use this instead.
