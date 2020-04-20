From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] FreeBSD packages: Init at 13.1
Date: Mon, 20 Apr 2020 05:29:04 +0000
Message-ID: <82131.rc411102523@nixpkgs.nixlore.dev>
In-Reply-To: <82131.rc391062300@nixpkgs.nixlore.dev>
References: <82131@nixpkgs.nixlore.dev> <82131.rc391062300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82131#discussion_r411102523
X-GitHub-Login: Ericson2314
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

Thanks!
