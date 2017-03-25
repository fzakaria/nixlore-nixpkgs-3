From: "rlupton20" <rlupton20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: running updatedb on the cli tries to write to /nix/store which is a read-only file system
Date: Sat, 25 Mar 2017 17:37:03 +0000
Message-ID: <24250.c289227053@nixpkgs.nixlore.dev>
In-Reply-To: <24250@nixpkgs.nixlore.dev>
References: <24250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24250#issuecomment-289227053
X-GitHub-Login: rlupton20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed with this commit:

https://github.com/NixOS/nixpkgs/commit/417dbaf6a34552f0c7d959e5a63e6672ff85c4d7#diff-8e7fcdc2b11daa4074e040076c6163cf

Can be made to work on 16.09 by pulling `findutils` from `unstable`.

Not quite sure why my search pulled up an old version, but that's another matter!
