From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lumo: init at 1.9.0-alpha
Date: Sat, 10 Nov 2018 13:07:20 +0000
Message-ID: <44076.rc232451667@nixpkgs.nixlore.dev>
In-Reply-To: <44076.patch.0e134bfa3425@nixpkgs.nixlore.dev>
References: <44076@nixpkgs.nixlore.dev> <44076.patch.0e134bfa3425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44076#discussion_r232451667
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojurescript/lumo/default.nix b/pkgs/development/interpreters/clojurescript/lumo/default.nix
> @@ -0,0 +1,269 @@
> [...]
> +                };
> +    
> +
> +    getJarPath = jarName: builtins.getAttr "jar"
> +                    (builtins.getAttr "path"
> +                      (builtins.head
> +                        (builtins.filter (p: (p.name == jarName))
> +                          cljdeps.packages)));

Can use `(lib.findFirst (p: p.name == jarName) null cljdeps.packages).path.jar`
