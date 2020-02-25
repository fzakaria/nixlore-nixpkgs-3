From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update tensorflow (1.15.1) to work with glibc 2.3 and bazel_1
Date: Tue, 25 Feb 2020 16:21:31 +0000
Message-ID: <81035.rc383987808@nixpkgs.nixlore.dev>
In-Reply-To: <81035.rc383987142@nixpkgs.nixlore.dev>
References: <81035@nixpkgs.nixlore.dev> <81035.rc383987142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81035#discussion_r383987808
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -114,6 +114,11 @@ let
>          url = "https://github.com/tensorflow/tensorflow/pull/29673/commits/498e35a3bfe38dd75cf1416a1a23c07c3b59e6af.patch";
>          sha256 = "1m2qmwv1ysqa61z6255xggwbq6mnxbig749bdvrhnch4zydxb4di";
>        })
> +      (fetchpatch {
> +        name = "backport-pr-18950.patch";
> +        url = "https://github.com/tensorflow/tensorflow/compare/master...hi-ogawa:grpc-backport-pr-18950.patch";

Fixed
