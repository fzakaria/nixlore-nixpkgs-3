From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmark: init at 1.3.6
Date: Sun, 18 Mar 2018 09:26:29 +0000
Message-ID: <37211.rc175282462@nixpkgs.nixlore.dev>
In-Reply-To: <37211.patch.c99a2da0bfbd@nixpkgs.nixlore.dev>
References: <37211@nixpkgs.nixlore.dev> <37211.patch.c99a2da0bfbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37211#discussion_r175282462
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/mmark/default.nix b/pkgs/tools/typesetting/mmark/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +buildGoPackage rec {
> +  name = "mmark-${version}";
> +  version = "1.3.6";
> +  rev = "v${version}";
> +
> +  goPackagePath = "github.com/miekg/mmark";
> +
> +  src = fetchgit {

Could you use `fetchFromGithub`?
