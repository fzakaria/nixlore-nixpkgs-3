From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-langserver: init at unstable-2018-03-05
Date: Mon, 12 Mar 2018 14:12:19 +0000
Message-ID: <36861.rc173809628@nixpkgs.nixlore.dev>
In-Reply-To: <36861.patch.79f4548aa2c4@nixpkgs.nixlore.dev>
References: <36861@nixpkgs.nixlore.dev> <36861.patch.79f4548aa2c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36861#discussion_r173809628
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go-langserver/default.nix b/pkgs/development/tools/go-langserver/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +  name = "go-langserver-${version}";
> +  version = "unstable-2018-03-05";
> +  rev = "5d7a5dd74738978d635f709669241f164c120ebd";
> +
> +  goPackagePath = "github.com/sourcegraph/go-langserver";
> +  subPackages = [ "." ];
> +
> +  src = fetchgit {

Could you use fetchFromGithub (in order to fetch a tgz instead of a git repository)?
