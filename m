From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lumo: init at 1.9.0-alpha
Date: Sun, 11 Nov 2018 23:05:12 +0000
Message-ID: <44076.rc232509001@nixpkgs.nixlore.dev>
In-Reply-To: <44076.patch.0e134bfa3425@nixpkgs.nixlore.dev>
References: <44076@nixpkgs.nixlore.dev> <44076.patch.0e134bfa3425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44076#discussion_r232509001
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojurescript/lumo/default.nix b/pkgs/development/interpreters/clojurescript/lumo/default.nix
> @@ -0,0 +1,257 @@
> [...]
> +    trimMainJsEnd = ''
> +      (let [string (slurp \"target/main.js\")]
> +        (spit \"target/main.js\"
> +          (subs string  0 (.indexOf string \"cljs.nodejs={};\"))))
> +    '';
> +
> +
> +    cljdeps   = import ./deps.nix;

Then change this to `cljdeps = import ./deps.nix pkgs;` while getting `pkgs` by adding it to the argument list at the top.
