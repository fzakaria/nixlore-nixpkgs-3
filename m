From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeself: backport megastep/makeself#142
Date: Tue, 02 Oct 2018 01:17:46 +0000
Message-ID: <45285.rc221802932@nixpkgs.nixlore.dev>
In-Reply-To: <45285.patch.eb84586cad3c@nixpkgs.nixlore.dev>
References: <45285@nixpkgs.nixlore.dev> <45285.patch.eb84586cad3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45285#discussion_r221802932
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/makeself/default.nix b/pkgs/applications/misc/makeself/default.nix
> @@ -11,7 +11,9 @@ stdenv.mkDerivation rec {
>      sha256 = "1lw3gx1zpzp2wmzrw5v7k31vfsrdzadqha9ni309fp07g8inrr9n";
>    };
>  
> -  patchPhase = ''
> +  patches = [ ./Use-rm-from-PATH.patch ];

Please switch to `fetchpatch` since upstream is now convinced.
