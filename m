From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmdb: build static and dynamic libs separately
Date: Tue, 11 Feb 2020 16:36:21 +0000
Message-ID: <79810.c584726030@nixpkgs.nixlore.dev>
In-Reply-To: <79810@nixpkgs.nixlore.dev>
References: <79810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79810#issuecomment-584726030
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-)  it's right that 100KB is very little.  I got a bit carried away by the general concept, thinking about its applicability to a wider range of libraries... so this is more of a guinea pig to me.

The complications might depend on your build system... when nix passes only one library version, there's only one way to link and that's what usage through pkg-config will do, I think.  When you have both, you have to choose somehow inside the build system.
