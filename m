From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ensure build/hostPatform when cross compiling from macOS
Date: Thu, 17 May 2018 13:38:47 +0000
Message-ID: <40639.rc188960014@nixpkgs.nixlore.dev>
In-Reply-To: <40639.patch.2c7742653c99@nixpkgs.nixlore.dev>
References: <40639@nixpkgs.nixlore.dev> <40639.patch.2c7742653c99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40639#discussion_r188960014
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -153,7 +153,7 @@ let
>      ++ optional hostPlatform.isCygwin expat
>      ++ [ db gdbm ncurses sqlite readline ]
>      ++ optionals x11Support [ tcl tk xlibsWrapper libX11 ]
> -    ++ optionals stdenv.isDarwin ([ CF ] ++ optional (configd != null) configd);
> +    ++ optionals hostPlatform.isDarwin ([ CF ] ++ optional (configd != null) configd);

This in fact means the same thing, but is clearer your way, so let's do it.
