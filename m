From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust build support: Find Cargo.lock file upwards in tree
Date: Tue, 09 Jan 2018 11:00:24 +0000
Message-ID: <30412.c356251938@nixpkgs.nixlore.dev>
In-Reply-To: <30412@nixpkgs.nixlore.dev>
References: <30412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30412#issuecomment-356251938
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be as simple as selecting a package that is built using the rust infrastructure and trying to build it. You can then make a change and build again. Something like the following from nixpkgs root (I don't have a computer to test)

```sh
nix-build -A alacritty
```
