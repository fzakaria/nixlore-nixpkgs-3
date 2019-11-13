From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlantis: init at 0.10.1
Date: Wed, 13 Nov 2019 08:05:18 +0000
Message-ID: <73278.rc345613964@nixpkgs.nixlore.dev>
In-Reply-To: <73278.patch.1846286251d9@nixpkgs.nixlore.dev>
References: <73278@nixpkgs.nixlore.dev> <73278.patch.1846286251d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73278#discussion_r345613964
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/atlantis/default.nix b/pkgs/applications/networking/cluster/atlantis/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {

looks like the repo has a go.mod, did you want try making this into a buildGoModule? Should remove need for deps.nix
