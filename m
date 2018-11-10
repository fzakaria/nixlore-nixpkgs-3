From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lumo: init at 1.9.0-alpha
Date: Sat, 10 Nov 2018 15:27:31 +0000
Message-ID: <44076.rc232455332@nixpkgs.nixlore.dev>
In-Reply-To: <44076.rc232455048@nixpkgs.nixlore.dev>
References: <44076@nixpkgs.nixlore.dev> <44076.rc232455048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44076#discussion_r232455332
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojurescript/lumo/package.json b/pkgs/development/interpreters/clojurescript/lumo/package.json
> @@ -0,0 +1,110 @@
> +{
> +  "name": "lumo-cljs",

Could be a good idea. Don't know if this has changed, but there was such a lack of example useage of yarn2nix in nixpkgs that I felt a bit on my own. That said, if you read the other 3 PR for lumo (lumo = lumo-cljs (lumo was already reserved on npm)), then all that the npm-module does is downloading a binary file from github, a binary file that can not run on nixos no matter the amount of binary hacking. So the npm module itself is useless in terms of lumo in Nixos. But I guess that the npm dependencies to build lumo could be shared, that would mean that I would need to make 40 nix derivations before we can build lumo in nixpkgs?
