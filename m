From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot override idris-no-deps in idrisPackages for builtin packages
Date: Fri, 02 Aug 2019 14:48:39 +0000
Message-ID: <64807.c517729078@nixpkgs.nixlore.dev>
In-Reply-To: <64807@nixpkgs.nixlore.dev>
References: <64807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64807#issuecomment-517729078
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well actually I know it will work, but still.

As a workaround if you don't want to change nixpkgs, an overlay should give no problems too:
```nix
import <nixpkgs> {
  overlays = [(self: super: {
    idrisPackages = super.idrisPackages.override {
      idris-no-deps = ...;
    };
  })];
}
```
