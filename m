From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unit: 1.12.0 -> 1.13.0
Date: Sun, 17 Nov 2019 07:26:18 +0000
Message-ID: <73491.rc347121444@nixpkgs.nixlore.dev>
In-Reply-To: <73491.patch.d5f8c4b1d18b@nixpkgs.nixlore.dev>
References: <73491@nixpkgs.nixlore.dev> <73491.patch.d5f8c4b1d18b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73491#discussion_r347121444
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/unit/default.nix b/pkgs/servers/http/unit/default.nix
> @@ -1,11 +1,18 @@
>  { stdenv, fetchFromGitHub, which
> -, withPython ? true, python
> -, withPHP72 ? true, php72
> -, withPHP73 ? false, php73
> -, withPerl ? true, perl
> +, ncurses
> +, withPython27 ? true, python27

python2 is EOL in 6 weeks, i would recommend using python37 if it's supported
