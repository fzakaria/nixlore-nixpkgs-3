From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clojure 1.10.1.492 -> 1.10.1.507 plus bugfix
Date: Wed, 12 Feb 2020 09:47:29 +0000
Message-ID: <79868.rc378140226@nixpkgs.nixlore.dev>
In-Reply-To: <79868.rc378071189@nixpkgs.nixlore.dev>
References: <79868@nixpkgs.nixlore.dev> <79868.rc378071189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79868#discussion_r378140226
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/default.nix b/pkgs/development/interpreters/clojure/default.nix
> @@ -2,31 +2,44 @@
> [...]
> -      install -Dt $out/bin clj clojure
> -      wrapProgram $out/bin/clj --prefix PATH : $out/bin:${binPath}
> -      wrapProgram $out/bin/clojure --prefix PATH : $out/bin:${binPath}
> -    '';
> +        # hotfixes https://clojure.atlassian.net/browse/TDEPS-150
> +        substituteInPlace clojure --replace \
> +          'if [[ "$stale" = true && "$describe" = false ]];' \
> +          'if [[ "$stale" = true && "$describe" = false && -z "$force_cp" ]];'

good point, it's pushed
