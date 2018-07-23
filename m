From: "ashgillman" <ashgillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to override the default compiler
Date: Mon, 23 Jul 2018 23:58:04 +0000
Message-ID: <38552.c407236789@nixpkgs.nixlore.dev>
In-Reply-To: <38552@nixpkgs.nixlore.dev>
References: <38552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38552#issuecomment-407236789
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had some luck with
```
  let
    nixpkgsFn = import <devpkgs>;
    # first instance
    pkgs = nixpkgsFn {};
    # second instance, using gcc49
    gcc49Pkgs = nixpkgsFn {
      config = {};
      overlays = [(self: super: {
        stdenv = super.overrideCC pkgs.stdenv pkgs.gcc49;
        inherit (pkgs) pam gcc48 gcc49 gcc5 gcc6 gcc7 gcc8;
      })];
    };
in
  ...
```
