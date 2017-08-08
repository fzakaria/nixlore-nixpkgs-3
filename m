From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Tue, 08 Aug 2017 10:45:52 +0000
Message-ID: <28029.rc131879191@nixpkgs.nixlore.dev>
In-Reply-To: <28029.rc131836210@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.rc131836210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r131879191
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

Yeah. Per the docs:

> When not performing substring expansion, using the form described below (e.g., ‘:-’), Bash tests for a parameter that is unset or null. Omitting the colon results in a test only for a parameter that is unset. Put another way, if the colon is included, the operator tests for both parameter’s existence and that its value is not null; if the colon is omitted, the operator tests only for existence.



https://www.gnu.org/software/bash/manual/html_node/Shell-Parameter-Expansion.html#Shell-Parameter-Expansion
