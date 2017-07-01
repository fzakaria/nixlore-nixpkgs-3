From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scyther: init at 1.1.3
Date: Sat, 01 Jul 2017 04:43:48 +0000
Message-ID: <27006.rc125154471@nixpkgs.nixlore.dev>
In-Reply-To: <27006.r47522600@nixpkgs.nixlore.dev>
References: <27006@nixpkgs.nixlore.dev> <27006.r47522600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27006#discussion_r125154471
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/programming/scyther/sources.nix b/pkgs/applications/science/programming/scyther/sources.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  showVersions = "{${lib.concatMapStringsSep ", " (s: s.name) versions}}";
> +in {
> +  getSource = version:
> +    let
> +      filtered = builtins.filter (s: s.name == "${version}") versions;
> +    in if filtered != [] then fetchSource (builtins.head filtered) else
> +      throw "Scyther version ${version} is not available, choose one of ${showVersions} instead.";

Friendly.
