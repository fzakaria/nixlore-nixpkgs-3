From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Git-Town Package
Date: Mon, 28 Jan 2019 09:07:06 +0000
Message-ID: <54732.rc251326892@nixpkgs.nixlore.dev>
In-Reply-To: <54732.patch.f80a30b6d047@nixpkgs.nixlore.dev>
References: <54732@nixpkgs.nixlore.dev> <54732.patch.f80a30b6d047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54732#discussion_r251326892
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/git-town/default.nix b/pkgs/tools/misc/git-town/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    buildFlagsArray = ''
> +    -ldflags=-X github.com/Originate/git-town/src/cmd.version=v${version} -X github.com/Originate/git-town/src/cmd.buildDate=nix
> +    '';
> +
> +    meta = {
> +      description = "Generic, high-level git support for git-flow workflows";
> +      homepage = http://www.git-town.com/;
> +      maintainers = [ "Originate" "allonsy" ];

`maintainers` should be a list of attributes of `stdenv.lib.maintainers`.
Add yourself to https://github.com/nixos/nixpkgs/blob/master/maintainers/maintainer-list.nix in a separate commit if you want to be a maintainer for this package.
