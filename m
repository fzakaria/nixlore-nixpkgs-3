From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_speechd:_0.8.8_=E2=86=92_0.9.1?=
Date: Wed, 21 May 2025 15:24:17 +0000
Message-ID: <78918.rc2100577053@nixpkgs.nixlore.dev>
In-Reply-To: <78918.rc2100305325@nixpkgs.nixlore.dev>
References: <78918@nixpkgs.nixlore.dev> <78918.rc2100305325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78918#discussion_r2100577053
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/speechd/default.nix b/pkgs/development/libraries/speechd/default.nix
> @@ -28,18 +39,43 @@ let
> [...]
>    pname = "speech-dispatcher";
> -  version = "0.8.8";
> +  version = "0.9.1";
>  
>    src = fetchurl {
> -    url = "http://www.freebsoft.org/pub/projects/speechd/${pname}-${version}.tar.gz";
> -    sha256 = "1wvck00w9ixildaq6hlhnf6wa576y02ac96lp6932h3k1n08jaiw";
> +    url = "https://github.com/brailcom/speechd/releases/download/${version}/${pname}-${version}.tar.gz";

The tarball is the upstream recommended distribution method. It typically contains some pre-built files that would be annoying to build (e.g. docs).
