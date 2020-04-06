From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add peertube
Date: Mon, 06 Apr 2020 20:31:49 +0000
Message-ID: <84189.rc404369552@nixpkgs.nixlore.dev>
In-Reply-To: <84189.rc403797715@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev> <84189.rc403797715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189#discussion_r404369552
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
> @@ -0,0 +1,200 @@
> [...]
> +      json = lib.importJSON path;
> +    in rec {
> +      version = json.tag;
> +      name = "${json.meta.name}-${version}";
> +      src = fetchFromGitHub json.github;
> +    };
> +
> +  yarn2nixPackage = let

So, this cannot work, because one of the dependencies ( https://github.com/Chocobozzz/jsonld-signatures/ ) has been removed by his author. To deal with that, I will need to upgrad epeertube to latest version, which may take a little longer than expected (but it will arrive at some point). In my case the dependency is already in my store, but there is no way that it is the case in the hydra yet.

I’ll keep this thread updated but it may take a few more days.
