From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] FreeBSD packages: Init at 13.1
Date: Wed, 11 Mar 2020 15:36:23 +0000
Message-ID: <82131.rc391062300@nixpkgs.nixlore.dev>
In-Reply-To: <82131.patch.0afe9d1f7043@nixpkgs.nixlore.dev>
References: <82131@nixpkgs.nixlore.dev> <82131.patch.0afe9d1f7043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82131#discussion_r391062300
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +, writeText, symlinkJoin
> +}:
> +
> +let
> +  version = "12";
> +
> +  fetchFreeBSD = path: sha256: fetchsvn {
> +    url = "https://svn.freebsd.org/base/stable/${version}/${path}";

`stable` branch [may not be](https://www.freebsd.org/doc/en_US.ISO8859-1/books/handbook/current-stable.html) stable. You can use [one of the releng branch](https://svnweb.freebsd.org/base/releng/12.1/) to track released code. Also you might want to stick to a particular svn revision, and not HEAD
