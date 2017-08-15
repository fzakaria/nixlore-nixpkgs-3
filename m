From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Tue, 15 Aug 2017 18:40:40 +0000
Message-ID: <28029.rc133269257@nixpkgs.nixlore.dev>
In-Reply-To: <28029.rc131836210@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.rc131836210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r133269257
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -3,6 +3,9 @@ set -o pipefail
>  
>  : ${outputs:=out}
>  
> +# If unset, assume the default hardening flags.
> +: ${NIX_HARDENING_ENABLE="fortify stackprotector pic strictoverflow format relro bindnow"}

Perhaps this should go in the setup-hook for cc-wrapper? `setup.sh` isn't exactly a paragon of clean layering, but I wouldn't want to make it worse.
