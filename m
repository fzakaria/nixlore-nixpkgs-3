From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Tue, 06 Mar 2018 19:20:13 +0000
Message-ID: <28029.rc172629757@nixpkgs.nixlore.dev>
In-Reply-To: <28029.rc131836210@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.rc131836210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r172629757
X-GitHub-Login: cstrahan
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

I could do that; do I then need to do something similar for bintools, though?
