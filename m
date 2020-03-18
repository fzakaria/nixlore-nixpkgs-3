From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mongodb: 3.4.10 -> 4.0.12
Date: Wed, 18 Mar 2020 22:06:43 +0000
Message-ID: <40082.c600882632@nixpkgs.nixlore.dev>
In-Reply-To: <40082@nixpkgs.nixlore.dev>
References: <40082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40082#issuecomment-600882632
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is proably more important than expected (also for backport to 20.03) because the mongodb package does not build with:
```
in job ‘nixos.tests.mongodb.x86_64-linux’:
Package ‘openssl-1.0.2u’ in /nix/store/76gxrrf0jmapcvw25prlqi6m89aa8q3p-source/pkgs/development/libraries/openssl/default.nix:130 is marked as insecure, refusing to evaluate.


Known issues:
 - Support for OpenSSL 1.0.2 ended with 2019.

You can install it anyway by whitelisting this package, using the
following methods:
```
The MongoDB package on both master and 20.03 does not build with the newer OpenSSL 1.1
As NixOS should probably keep support for MongoDB, this needs to be both merged and backported.
