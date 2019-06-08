From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boehm-gc: remove libatomic_ops, guile: 2.2.3 -> 2.2.4
Date: Sat, 08 Jun 2019 02:52:52 +0000
Message-ID: <62850.rc291792084@nixpkgs.nixlore.dev>
In-Reply-To: <62850.patch.e44fd14f6983@nixpkgs.nixlore.dev>
References: <62850@nixpkgs.nixlore.dev> <62850.patch.e44fd14f6983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62850#discussion_r291792084
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boehm-gc/default.nix b/pkgs/development/libraries/boehm-gc/default.nix
> @@ -14,9 +14,6 @@ stdenv.mkDerivation rec {
>      sha256 = "1798rp3mcfkgs38ynkbg2p47bq59pisrc6mn0l20pb5iczf0ssj3";
>    };
>  
> -  buildInputs = [ libatomic_ops ];

Could you verify this works on 32-bit arm? I recall having to add it for static nix compilation, but maybe that was just because boost thought it needed it:

https://github.com/NixOS/nixpkgs/pull/56281/commits/f1a5fb8051940d73f56eb5984a00705d83c4042d
