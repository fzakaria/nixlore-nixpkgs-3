From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lumo: init at 1.9.0-alpha
Date: Mon, 12 Nov 2018 13:42:41 +0000
Message-ID: <44076.rc232660621@nixpkgs.nixlore.dev>
In-Reply-To: <44076.rc232509001@nixpkgs.nixlore.dev>
References: <44076@nixpkgs.nixlore.dev> <44076.rc232509001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44076#discussion_r232660621
X-GitHub-Login: hlolli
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

good idea, I do that!
