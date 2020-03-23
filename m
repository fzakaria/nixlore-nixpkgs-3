From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linphone: 3.12.0 -> unstable-2020-03-06
Date: Mon, 23 Mar 2020 17:40:17 +0000
Message-ID: <82939.rc396635129@nixpkgs.nixlore.dev>
In-Reply-To: <82939.patch.8b2abbbcb53e@nixpkgs.nixlore.dev>
References: <82939@nixpkgs.nixlore.dev> <82939.patch.8b2abbbcb53e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82939#discussion_r396635129
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/linphone/default.nix b/pkgs/applications/networking/instant-messengers/linphone/default.nix
> @@ -53,13 +53,20 @@ in stdenv.mkDerivation rec {
> [...]
> +  #
> +  # But let's use this fetchgit anyway here so it's already in use when the
> +  # version information parsing works and one can test it now.
> +  src = fetchgit {
> +    url = "https://gitlab.linphone.org/BC/public/linphone-desktop.git";
> +    rev = "971997e162558d37051f89c9c34bbc240135f704";
> +    sha256 = "1cdlf7m2d7izx6jnmdplzya6b2d3hflxwr07xb68cgk9zpfigj67";
> +    leaveDotGit = true;

I understand the reasoning, but this might lead to interesting hash-stability issues sometimes. Or maybe we'll get lucky.
