From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.stdenv: use cmake without curl to bootstrap clang
Date: Mon, 12 Dec 2016 17:01:23 +0000
Message-ID: <21099.rc91990437@nixpkgs.nixlore.dev>
In-Reply-To: <21099.rc91961528@nixpkgs.nixlore.dev>
References: <21099@nixpkgs.nixlore.dev> <21099.rc91961528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21099#discussion_r91990437
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
> @@ -58,6 +61,7 @@ stdenv.mkDerivation rec {
>        "--no-system-jsoncpp"
>      ]
>      ++ optional (!stdenv.isCygwin) "--system-libs"

That's what I was thinking, and it looks like I missed `--no-system-libarchive`, if I use that I can get rid of openssl without most of #21101
