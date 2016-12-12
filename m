From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.stdenv: use cmake without curl to bootstrap clang
Date: Mon, 12 Dec 2016 16:04:02 +0000
Message-ID: <21099.rc91976883@nixpkgs.nixlore.dev>
In-Reply-To: <21099.rc91961528@nixpkgs.nixlore.dev>
References: <21099@nixpkgs.nixlore.dev> <21099.rc91961528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21099#discussion_r91976883
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
> @@ -58,6 +61,7 @@ stdenv.mkDerivation rec {
>        "--no-system-jsoncpp"
>      ]
>      ++ optional (!stdenv.isCygwin) "--system-libs"

Oh you mean for things built with cmake? Not sure, but it was my understanding these libraries would be used to implement cmake functionality itself, not to be used for building/linking other things... but maybe that's not so.
Do you know? As you say, those should be explicitly listing the libraries they need via buildInputs.
