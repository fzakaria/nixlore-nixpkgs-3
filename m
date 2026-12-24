From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurialFull: don't check Python metadata
Date: Thu, 24 Dec 2026 19:57:02 +0000
Message-ID: <606992.rc5049775946@nixpkgs.nixlore.dev>
In-Reply-To: <606992.patch.f1429f149453@nixpkgs.nixlore.dev>
References: <606992@nixpkgs.nixlore.dev> <606992.patch.f1429f149453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606992#discussion_r5049775946
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224195702.yUEIqAcK9eW7G2egTdeD2PiwKJuej76ElZrddyJzROw@z>

> diff --git a/pkgs/by-name/me/mercurial/package.nix b/pkgs/by-name/me/mercurial/package.nix
> @@ -122,6 +122,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
>          --zsh contrib/zsh_completion
>      '';
>  
> +  # the pname suffix causes no package metadata to be found
> +  dontCheckPythonMetadata = fullBuild;

In this form it looks like it triggers `mercurial` rebuild as well. Worth passing just for `mercurialFull`?
