From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeself: backport megastep/makeself#142
Date: Mon, 01 Oct 2018 22:41:40 +0000
Message-ID: <45285.rc221779385@nixpkgs.nixlore.dev>
In-Reply-To: <45285.rc211189423@nixpkgs.nixlore.dev>
References: <45285@nixpkgs.nixlore.dev> <45285.rc211189423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45285#discussion_r221779385
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/makeself/default.nix b/pkgs/applications/misc/makeself/default.nix
> @@ -12,6 +12,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    patchPhase = ''
> +    sed -e "s|/bin/rm|rm|" -i makeself-header.sh

Thanks for the review, and sorry for the late response. I've rebased this PR and incorporated your suggestions.
