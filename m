From: "stolyaroleh" <stolyaroleh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost170: Fix cmake files
Date: Sun, 01 Mar 2020 02:51:04 +0000
Message-ID: <73940.c593045857@nixpkgs.nixlore.dev>
In-Reply-To: <73940@nixpkgs.nixlore.dev>
References: <73940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73940#issuecomment-593045857
X-GitHub-Login: stolyaroleh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not using separate outputs with Boost is a bad idea, since the headers alone are 156M:
```
$ du -hs $(nix-build --attr boost.dev)
156M	/nix/store/c9cga0sq8hykyviaz37bgb63lyjnlfvx-boost-1.69.0-dev
```
