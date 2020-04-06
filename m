From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add peertube
Date: Mon, 06 Apr 2020 02:17:40 +0000
Message-ID: <84189.rc403797715@nixpkgs.nixlore.dev>
In-Reply-To: <84189.patch.c64d89faf20b@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev> <84189.patch.c64d89faf20b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189#discussion_r403797715
X-GitHub-Login: mkg20001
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

I don't think this is good. Instead the tool should be part of nixpkgs.

Another problem is: If the source is required to evaluate the derivation (not build it, just evaluate) then that means that nix needs to download the source even to just build the .drv file

An idea would be to add the yarn.lock to nixpkgs aswell as the tool and then pull the yarn.lock from nixpkgs, so evaluation does not depend on external dependecies
