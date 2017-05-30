From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python27Packages.pillow doesn't include header files
Date: Tue, 30 May 2017 17:47:57 +0000
Message-ID: <25764.c304955667@nixpkgs.nixlore.dev>
In-Reply-To: <25764@nixpkgs.nixlore.dev>
References: <25764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25764#issuecomment-304955667
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ `nix-shell -p zlib`
$ env | grep FLAGS
```
You'll see the flags, however, these are `NIX_...` flags, and `setuptools` likely doesn't see this. Checking the Nix expression for `pillow`, there's quite some patching involved to make it find its dependencies.

Unfortunately just using `pip` as you would on another distro isn't so trivial with NixOS.
