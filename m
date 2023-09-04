From: "aschleck" <aschleck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspell cannot find installed dictionaries when using nix-shell
Date: Mon, 04 Sep 2023 17:00:10 +0000
Message-ID: <34308.c1705540597@nixpkgs.nixlore.dev>
In-Reply-To: <34308@nixpkgs.nixlore.dev>
References: <34308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34308#issuecomment-1705540597
X-GitHub-Login: aschleck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alkeryn I may be misunderstanding you but here's a `default.nix` that works for me:
```
{ pkgs ? import <nixpkgs> {} }:

let
  aspellWithEn = pkgs.aspellWithDicts(ps: [ps.en]);
in
pkgs.mkShell {
  nativeBuildInputs = with pkgs.buildPackages; [ aspellWithEn ];
}
```
