From: "fishi0x01" <fishi0x01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] creddump: init at 0.3
Date: Sat, 07 Mar 2020 23:47:57 +0000
Message-ID: <78483.rc389320990@nixpkgs.nixlore.dev>
In-Reply-To: <78483.rc383029858@nixpkgs.nixlore.dev>
References: <78483@nixpkgs.nixlore.dev> <78483.rc383029858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78483#discussion_r389320990
X-GitHub-Login: fishi0x01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/creddump/default.nix b/pkgs/tools/security/creddump/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, fetchFromGitHub, python27, python27Packages }:
> +
> +python27Packages.buildPythonApplication rec {
> +  pname = "creddump";
> +  version = "0.3";

`0.3` is the latest official release of `creddump`, which is reflected in that git repo. You can see it in the commit comments + repo description. 
However, I agree it would have been nice if they had added a tag.

As an alternative, I am fetching now from the kali repo from latest stable tag: https://gitlab.com/kalilinux/packages/creddump/-/tags

Is that better?
