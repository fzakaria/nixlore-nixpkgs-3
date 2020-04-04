From: "gnprice" <gnprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: 2.25.1 -> 2.26.0
Date: Sat, 04 Apr 2020 21:51:58 +0000
Message-ID: <83210.rc403530657@nixpkgs.nixlore.dev>
In-Reply-To: <83210.patch.8c45770f919f@nixpkgs.nixlore.dev>
References: <83210@nixpkgs.nixlore.dev> <83210.patch.8c45770f919f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83210#discussion_r403530657
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -181,7 +181,7 @@ stdenv.mkDerivation {
>        ln -s $out/libexec/git-core/git-http-backend $out/bin/git-http-backend
>      '' + stdenv.lib.optionalString perlSupport ''
>        # wrap perl commands
> -      makeWrapper "$out/share/git/contrib/credential/netrc/git-credential-netrc" $out/bin/git-credential-netrc \
> +      makeWrapper "$out/share/git/contrib/credential/netrc/git-credential-netrc.perl" $out/bin/git-credential-netrc \

Looks like the relevant upstream commit is this one: https://github.com/git/git/commit/1c78c78d2

This script now requires a `make` step -- `git-credential-netrc.perl` is just a source file (which is why it was renamed), and the ultimate executable is still named `git-credential-netrc`.

The existing `make` steps in `postBuild` may provide a useful model.
