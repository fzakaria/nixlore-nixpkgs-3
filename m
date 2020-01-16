From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] topgrade: fix, add darwin Foundation framework
Date: Thu, 16 Jan 2020 00:45:15 +0000
Message-ID: <77700.rc367180895@nixpkgs.nixlore.dev>
In-Reply-To: <77700.patch.212e7ea2f181@nixpkgs.nixlore.dev>
References: <77700@nixpkgs.nixlore.dev> <77700.patch.212e7ea2f181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77700#discussion_r367180895
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/topgrade/default.nix b/pkgs/tools/misc/topgrade/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchFromGitHub, rustPlatform }:
> +{ stdenv, fetchFromGitHub, rustPlatform, darwin }:

you should request `Foundation` instead of `darwin`. Here's an example:
- https://github.com/NixOS/nixpkgs/blob/d8d882e9978cff80e7ff8828203ebd419261c456/pkgs/top-level/all-packages.nix#L19044-L19047
- https://github.com/NixOS/nixpkgs/blob/d8d882e9978cff80e7ff8828203ebd419261c456/pkgs/applications/misc/kitty/default.nix#L8
