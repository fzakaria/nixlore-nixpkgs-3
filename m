From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.stdenv: use cmake without curl to bootstrap clang
Date: Mon, 12 Dec 2016 16:05:07 +0000
Message-ID: <21099.rc91977161@nixpkgs.nixlore.dev>
In-Reply-To: <21099.rc91961528@nixpkgs.nixlore.dev>
References: <21099@nixpkgs.nixlore.dev> <21099.rc91961528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21099#discussion_r91977161
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
> @@ -58,6 +61,7 @@ stdenv.mkDerivation rec {
>        "--no-system-jsoncpp"
>      ]
>      ++ optional (!stdenv.isCygwin) "--system-libs"

(it does seem useful to prevent cmake from using curl/openssl/etc at all, since AFAIK they're only used to fetch sources which we shouldn't be doing anyway...)
