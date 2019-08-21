From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adoptopenjdk-icedtea-web: rename from icedtea_web
Date: Wed, 21 Aug 2019 20:29:52 +0000
Message-ID: <67214.c523636125@nixpkgs.nixlore.dev>
In-Reply-To: <67214@nixpkgs.nixlore.dev>
References: <67214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67214#issuecomment-523636125
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One could technically try to build `firefox-esr-52` with icedtea support, but the package is marked as insecure, so before doing
```
nix-build -I nixpkgs=./ -E 'with import <nixpkgs> { }; wrapFirefox firefox-esr-52-unwrapped { cfg = {icedtea = true;}; }'
```
they would also need to add
```nix
  permittedInsecurePackages = [
    "firefox-52.9.0esr"
    "firefox-esr-unwrapped-52.9.0esr"
  ];
```
To their nix/nixos configuration.
