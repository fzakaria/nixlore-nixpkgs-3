From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't use HaskellPackages.servant_0_9
Date: Mon, 24 Oct 2016 12:28:20 +0000
Message-ID: <19819.c255726524@nixpkgs.nixlore.dev>
In-Reply-To: <19819@nixpkgs.nixlore.dev>
References: <19819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19819#issuecomment-255726524
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using nixpkgs master at 9088abc, it would also fail with:
```
→ NIX_PATH=nixpkgs=/home/vagrant/projects/nix/nixpkgs nix-shell -p '(import <nixpkgs> {}).haskellPackages.ghcWithPackages (p: with p; [servant_0_9_0_1])'

Setup: Encountered missing dependencies:
http-api-data ==0.3.*
```
I can use the [following override](https://www.refheap.com/123498) to make it work.
