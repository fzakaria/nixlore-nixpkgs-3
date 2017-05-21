From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add `*Platform.is*` predicates and alias `stdenv.is*` to `hostPlatform`'s
Date: Sun, 21 May 2017 20:55:08 +0000
Message-ID: <25976.rc117642627@nixpkgs.nixlore.dev>
In-Reply-To: <25976.rc117640552@nixpkgs.nixlore.dev>
References: <25976@nixpkgs.nixlore.dev> <25976.rc117640552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25976#discussion_r117642627
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8653,15 +8653,19 @@ with pkgs;
> [...]
> -  libiconv = if stdenv ? cross then
> -    (if stdenv.cross.libc == "glibc" then libcCross
> -      else if stdenv.cross.libc == "libSystem" then darwin.libiconv
> -      else libiconvReal)
> -    else if stdenv.isGlibc then glibcIconv stdenv.cc.libc
> -    else if stdenv.isDarwin then darwin.libiconv
> +  # GNU libc provides libiconv so systems with glibc don't need to build
> +  # libiconv separately. Additionally, Apple forked/repackaged libiconv so we

Hmm a few things

1. The newish `glibcIconv` is just some copped headers, so it's safe and simplest to depend on libiconv unconditionally.

2. As far as `-l` goes it reminds me of needing to link pthread or not. Maybe something to be done for both. Alternatively, maybe `glibcIconv` can include a dummy static lib or something, so we can unconditionally link it.

3. This PR preserves the existing native behavior, so it would be best to do setup hooks in a follow-up PR.
