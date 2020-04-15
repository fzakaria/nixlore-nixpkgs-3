From: "jamesottaway" <jamesottaway@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.25.1 -> 2.26.1
Date: Wed, 15 Apr 2020 04:25:37 +0000
Message-ID: <85263.rc408573039@nixpkgs.nixlore.dev>
In-Reply-To: <85263.patch.fbd29dcbe7ec@nixpkgs.nixlore.dev>
References: <85263@nixpkgs.nixlore.dev> <85263.patch.fbd29dcbe7ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85263#discussion_r408573039
X-GitHub-Login: jamesottaway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -189,7 +189,7 @@ stdenv.mkDerivation {
>        ln -s $out/libexec/git-core/git-http-backend $out/bin/git-http-backend
>      '' + stdenv.lib.optionalString perlSupport ''
>        # wrap perl commands
> -      makeWrapper "$out/share/git/contrib/credential/netrc/git-credential-netrc" $out/bin/git-credential-netrc \
> +      makeWrapper "$out/share/git/contrib/credential/netrc/git-credential-netrc.perl" $out/bin/git-credential-netrc \

This was due to git/git@1c78c78d2513eaf22105c87484c65b4eecdf0bfc
