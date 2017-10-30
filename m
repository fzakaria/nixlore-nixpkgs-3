From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joker: init at 0.8.6
Date: Mon, 30 Oct 2017 00:37:36 +0000
Message-ID: <30942.rc147601786@nixpkgs.nixlore.dev>
In-Reply-To: <30942.patch.a167ea6875ed@nixpkgs.nixlore.dev>
References: <30942@nixpkgs.nixlore.dev> <30942.patch.a167ea6875ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30942#discussion_r147601786
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/joker/default.nix b/pkgs/development/interpreters/joker/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  goDeps = ./deps.nix;
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/candid82/joker;
> +    description = "A small Clojure interpreter and linter written in Go";
> +    license = licenses.epl10;
> +    platforms = stdenv.lib.platforms.all;

Please delete `stdenv.lib` here and below.
