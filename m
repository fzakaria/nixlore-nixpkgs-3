From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add peertube
Date: Mon, 06 Apr 2020 02:19:26 +0000
Message-ID: <84189.rc403798122@nixpkgs.nixlore.dev>
In-Reply-To: <84189.rc403797715@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev> <84189.rc403797715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189#discussion_r403798122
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

Inspiration can be taken from https://github.com/mkg20001/nix-node-package/blob/master/nix/default.nix which solves that problem and also the one where the nodeHeaders are pulled separately
