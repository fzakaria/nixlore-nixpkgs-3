From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensm: 3.3.20 -> 3.3.21
Date: Wed, 10 Oct 2018 15:42:53 +0000
Message-ID: <47732.rc224133872@nixpkgs.nixlore.dev>
In-Reply-To: <47732.rc223468109@nixpkgs.nixlore.dev>
References: <47732@nixpkgs.nixlore.dev> <47732.rc223468109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47732#discussion_r224133872
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/opensm/default.nix b/pkgs/tools/networking/opensm/default.nix
> @@ -16,6 +17,8 @@ stdenv.mkDerivation rec {
>  
>    preConfigure = "bash ./autogen.sh";

Aha

> # This setup hook causes the fixup phase to rewrite all script
> [...]
> `newPath="$(command -v "$(basename "$oldPath")" || true)"

So, as is, it should be fine to use for patching build scripts.

When executed during the fixup phase (in the target env), it will patch to use the target env, but when executed during preConfigure (in the build env), it will actually patch to use the build env.
