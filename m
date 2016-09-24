From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update salt to 2016.3.3
Date: Sat, 24 Sep 2016 07:15:19 +0000
Message-ID: <18906.c249350199@nixpkgs.nixlore.dev>
In-Reply-To: <18906@nixpkgs.nixlore.dev>
References: <18906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18906#issuecomment-249350199
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I just saw that these are referenced via `python-packages.nix`. That's wrong. `python-packages.nix` should only contain packages that are primarily used as libraries. If these two are applications, then the `callPackage` should be in `all-packages.nix`.
