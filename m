From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Thu, 24 May 2018 07:15:09 +0000
Message-ID: <28029.rc190485610@nixpkgs.nixlore.dev>
In-Reply-To: <28029.rc190481111@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.rc190481111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r190485610
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
> @@ -57,8 +57,8 @@ fi
>  
>  source @out@/nix-support/add-hardening.sh
>  
> -extraAfter=("${hardeningLDFlags[@]}")
> -extraBefore=()
> +extraAfter=()

Can the hardening flags be injected at the start instead of the end? I'd hate to see us reintroduce the problems that prompted this PR in the first place.
