From: "lambdafu" <lambdafu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc has two versions of librand
Date: Wed, 25 Sep 2019 19:51:18 +0000
Message-ID: <69430.c535184039@nixpkgs.nixlore.dev>
In-Reply-To: <69430@nixpkgs.nixlore.dev>
References: <69430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69430#issuecomment-535184039
X-GitHub-Login: lambdafu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used this default.nix file and "nix-shell .", but I also tried installing cargo and rustc system wide and with "nix-shell -p".
```
let
   pkgs = import <nixpkgs> {};
in pkgs.stdenv.mkDerivation rec {
  name = "rust-env";
  buildInputs = with pkgs; [ cargo rustc ];
}
```
