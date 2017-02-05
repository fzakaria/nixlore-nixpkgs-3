From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.callCabal2nix: provide fallback name
Date: Sun, 05 Feb 2017 18:50:14 +0000
Message-ID: <22427.c277539921@nixpkgs.nixlore.dev>
In-Reply-To: <22427@nixpkgs.nixlore.dev>
References: <22427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22427#issuecomment-277539921
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can reproduce the error with this:
```nix
let
pkgs = import <nixpkgs> {};
src = pkgs.fetchFromGitHub {
  owner = "gtk2hs";
  repo = "gtk2hs";
  rev = "eee61d84edf1dd44f8d380d7d7cae2405de50124";
  sha256 = "12i53grimni0dyjqjydl120z5amcn668w4pfhl8dxscjh4a0l5nb";
};
in pkgs.haskellPackages.callCabal2nix "${src}/tools" {}
```
