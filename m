From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix device wait in containers
Date: Tue, 11 Oct 2016 19:41:11 +0000
Message-ID: <19128.c253022556@nixpkgs.nixlore.dev>
In-Reply-To: <19128@nixpkgs.nixlore.dev>
References: <19128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19128#issuecomment-253022556
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks evaluation of nixos tests; I verified by reverting the merge locally. Test case:

```
$ nix-build nixos/release.nix -A tests.networking.scripted.sit.x86_64-linux --dry-run
```
