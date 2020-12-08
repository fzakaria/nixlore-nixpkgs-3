From: "stevenroose" <stevenroose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add peertube
Date: Tue, 08 Dec 2020 23:22:31 +0000
Message-ID: <84189.rc538884567@nixpkgs.nixlore.dev>
In-Reply-To: <84189.rc403797715@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev> <84189.rc403797715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189#discussion_r538884567
X-GitHub-Login: stevenroose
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

Shouldn't you be able to use `mkYarnPackage` here?
