From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pplatex: init at unstable-2015-09-14
Date: Fri, 15 Nov 2019 18:28:40 +0000
Message-ID: <73461.rc346953969@nixpkgs.nixlore.dev>
In-Reply-To: <73461.rc346949101@nixpkgs.nixlore.dev>
References: <73461@nixpkgs.nixlore.dev> <73461.rc346949101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73461#discussion_r346953969
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/pplatex/default.nix b/pkgs/tools/typesetting/tex/pplatex/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pkgconfig,
> +  pcre,
> +} :
> +  stdenv.mkDerivation rec {
> +    pname = "pplatex";
> +    rev = "5cec891ad6aec0115081cdd114ae1cc4f1ed7c06";
> +
> +    version = "1.0-pre-${builtins.substring 0 6 rev}";

I decided because 23 commits  (some windows specific, but still) on HEAD vs 13 commits in rc2. Fixed
