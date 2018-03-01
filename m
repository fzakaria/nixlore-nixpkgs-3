From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MySQL 5.7 fails to build recently
Date: Thu, 01 Mar 2018 12:43:41 +0000
Message-ID: <35692.c369580145@nixpkgs.nixlore.dev>
In-Reply-To: <35692@nixpkgs.nixlore.dev>
References: <35692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35692#issuecomment-369580145
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{pkgs, ...}: {
  services.mysql.enable = true;
  services.mysql.package = pkgs.mysql57.override {
    stdenv = pkgs.overrideCC pkgs.stdenv pkgs.gcc6;
  };
}
```

Seems to build correctly with GCC 6.4 for me (running nixos-unstable).
