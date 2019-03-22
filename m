From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bicon: init at unstable-2018-08-10
Date: Fri, 22 Mar 2019 18:49:48 +0000
Message-ID: <58128.rc268298081@nixpkgs.nixlore.dev>
In-Reply-To: <58128.patch.fd898f66949e@nixpkgs.nixlore.dev>
References: <58128@nixpkgs.nixlore.dev> <58128.patch.fd898f66949e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58128#discussion_r268298081
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bicon/default.nix b/pkgs/applications/misc/bicon/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  fribidi,
> +  kbd,
> +  xkbutils
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "bicon";
> +  version = "38725c062a83ab19c4e4b4bc20eb9535561aa76c";

When using a git revision, it is required to use the commit date of that revision.

>  If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in `"YYYY-MM-DD"` format. Also append `"unstable"` to the name - e.g., `"pkgname-unstable-2014-09-23"`. 
— https://nixos.org/nixpkgs/manual/#sec-package-naming

(The use of `pname` and `version` here means that `version` should be `unstable-2018-09-10`.)

Furthermore, it might be preferred to use a released version unless the git revision used is undeniably preferred. I see there is one commit (+1 merge) since 0.5, I leave it to your judgement to know whether they warrant the use of an "unstable" version or not.
