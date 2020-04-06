From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add peertube
Date: Mon, 06 Apr 2020 16:20:34 +0000
Message-ID: <84189.rc404220427@nixpkgs.nixlore.dev>
In-Reply-To: <84189.rc403797715@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev> <84189.rc403797715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189#discussion_r404220427
X-GitHub-Login: matthiasbeyer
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

@immae care to contribute this? I'm new to the node packaging infra and thus do not entirely understand how to approach this.
