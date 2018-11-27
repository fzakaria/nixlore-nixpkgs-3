From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rmount: init at 1.0.1
Date: Tue, 27 Nov 2018 01:43:06 +0000
Message-ID: <48120.rc236493053@nixpkgs.nixlore.dev>
In-Reply-To: <48120.patch.f0ff0c9313a0@nixpkgs.nixlore.dev>
References: <48120@nixpkgs.nixlore.dev> <48120.patch.f0ff0c9313a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48120#discussion_r236493053
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/rmount/default.nix b/pkgs/tools/filesystems/rmount/default.nix
> @@ -12,23 +11,24 @@ stdenv.mkDerivation rec {
>      sha256 = "1wjmfvbsq3126z51f2ivj85cjmkrzdm2acqsiyqs57qga2g6w5p9";
>    };

With GitHub, it is preferred to use fetchFromGitHub, since it will make use of GitHub specific end-points to fetch the revision in a way that's (1) safe from their sometimes-changing archives (2) better-suited to fetch than plain git. Its use is pretty much like fetchgit, except that you pass `owner` and `repo` instead of `url`.
