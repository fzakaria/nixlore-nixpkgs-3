From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Feat termdown at 1.11.0
Date: Tue, 07 Mar 2017 00:52:22 +0000
Message-ID: <23403.rc104564094@nixpkgs.nixlore.dev>
In-Reply-To: <23403.patch.7a46f15bc9fe@nixpkgs.nixlore.dev>
References: <23403@nixpkgs.nixlore.dev> <23403.patch.7a46f15bc9fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23403#discussion_r104564094
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/termdown/default.nix b/pkgs/applications/misc/termdown/default.nix
> @@ -0,0 +1,27 @@
> +{ pkgs, stdenv, fetchFromGitHub, buildPythonApplication,

Please don't pass in `pkgs`, since you've passed in all your dependencies.
