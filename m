From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Thu, 24 May 2018 06:50:39 +0000
Message-ID: <28029.rc190481111@nixpkgs.nixlore.dev>
In-Reply-To: <28029.patch.806edaa0a20d@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.patch.806edaa0a20d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r190481111
X-GitHub-Login: Ericson2314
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

@oxij @FRidh if we do all of this PR *but* this part, we should have the same behavior as before. That seems like a good start to me
