From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lumo: init at 1.9.0-alpha
Date: Sat, 10 Nov 2018 15:18:08 +0000
Message-ID: <44076.rc232455048@nixpkgs.nixlore.dev>
In-Reply-To: <44076.patch.0e134bfa3425@nixpkgs.nixlore.dev>
References: <44076@nixpkgs.nixlore.dev> <44076.patch.0e134bfa3425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44076#discussion_r232455048
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojurescript/lumo/package.json b/pkgs/development/interpreters/clojurescript/lumo/package.json
> @@ -0,0 +1,110 @@
> +{
> +  "name": "lumo-cljs",

Would it be possible to add `lumo-cljs` to `pkgs/development/node-packages/node-packages-v8.json`. 
Then we can share its dependencies with other node packages. 17k of dependencies is not acceptable for a single package. Git and nix do not like large files like this.
