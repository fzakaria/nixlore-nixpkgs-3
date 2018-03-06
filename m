From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Tue, 06 Mar 2018 20:59:35 +0000
Message-ID: <28029.rc172657721@nixpkgs.nixlore.dev>
In-Reply-To: <28029.rc131836210@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.rc131836210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r172657721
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

Yeah if we go with two separate env vars, then it is not a problem.
