From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todolist: init at 0.8
Date: Tue, 20 Mar 2018 19:55:15 +0000
Message-ID: <37463.rc175902144@nixpkgs.nixlore.dev>
In-Reply-To: <37463.patch.300a28bb31cf@nixpkgs.nixlore.dev>
References: <37463@nixpkgs.nixlore.dev> <37463.patch.300a28bb31cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37463#discussion_r175902144
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/todolist/default.nix b/pkgs/applications/misc/todolist/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +buildGoPackage rec {
> +  name = "todolist-${version}";
> +  version = "0.8";
> +  rev = "${version}";
> +
> +  goPackagePath = "github.com/gammons/todolist";
> +
> +  src = fetchgit {

Could you use `fetchFromGitHub` please?
