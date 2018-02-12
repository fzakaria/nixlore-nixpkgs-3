From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] massren: init at 1.5.4
Date: Mon, 12 Feb 2018 16:28:57 +0000
Message-ID: <34880.rc167609773@nixpkgs.nixlore.dev>
In-Reply-To: <34880.patch.b5c8eb8280bf@nixpkgs.nixlore.dev>
References: <34880@nixpkgs.nixlore.dev> <34880.patch.b5c8eb8280bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34880#discussion_r167609773
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/massren/default.nix b/pkgs/tools/misc/massren/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub, pkgs }:

Please remove the 'pkgs' argument. (It's both unused and not recommended to take it as argument -- better be explicit about dependencies.)
