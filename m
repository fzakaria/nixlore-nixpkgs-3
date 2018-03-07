From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Wed, 07 Mar 2018 00:38:03 +0000
Message-ID: <28029.rc172708087@nixpkgs.nixlore.dev>
In-Reply-To: <28029.rc172694259@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.rc172694259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r172708087
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-flags.sh b/pkgs/build-support/cc-wrapper/add-flags.sh
> @@ -10,6 +10,7 @@ var_templates_list=(
>      NIX+CXXSTDLIB_COMPILE
>      NIX+CXXSTDLIB_LINK
>      NIX+GNATFLAGS_COMPILE
> +    NIX+HARDENING_ENABLE

Actually wait, this would append it twice. Should only be in `bintools-wrapper`.
