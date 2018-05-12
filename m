From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrobuilder: init at 2018_04_28
Date: Sat, 12 May 2018 16:12:43 +0000
Message-ID: <40240.rc187776576@nixpkgs.nixlore.dev>
In-Reply-To: <40240.patch.37af5704f91c@nixpkgs.nixlore.dev>
References: <40240@nixpkgs.nixlore.dev> <40240.patch.37af5704f91c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40240#discussion_r187776576
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/distrobuilder/default.nix b/pkgs/tools/virtualization/distrobuilder/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +buildGoPackage rec {
> +  name = "distrobuilder-unstable-${version}";
> +  version = "2018-04-28";
> +  rev = "406fd5fe7dec4a969ec08bdf799c8ae483d37489";
> +
> +  goPackagePath = "github.com/lxc/distrobuilder";
> +
> +  src = fetchgit {

You should use fetchFromGitHub here unless the repo needs submodules.
