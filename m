From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gwrap: remove unnecessary checks
Date: Thu, 22 Dec 2016 19:46:17 +0000
Message-ID: <21344.rc93685502@nixpkgs.nixlore.dev>
In-Reply-To: <21344.rc93683545@nixpkgs.nixlore.dev>
References: <21344@nixpkgs.nixlore.dev> <21344.rc93683545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21344#discussion_r93685502
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/guile/g-wrap/default.nix b/pkgs/development/tools/guile/g-wrap/default.nix
> @@ -9,13 +9,10 @@ stdenv.mkDerivation rec {
> [...]
>    # used by Guile-GNOME).
> -  buildInputs = [ guile pkgconfig glib ]
> -    ++ stdenv.lib.optional doCheck guile_lib;
> +  buildInputs = [ guile pkgconfig glib guile_lib ];
>  
>    propagatedBuildInputs = [ libffi ];
>  
> -  doCheck = !stdenv.isFreeBSD; # XXX: 00-socket.test hangs

We could change this to `doCheck = true;`
