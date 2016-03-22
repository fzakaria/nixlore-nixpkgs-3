From: "ryanartecona" <ryanartecona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gobject-introspection wants to use darwin host otool instead of our stdenv one
Date: Tue, 22 Mar 2016 23:06:50 +0000
Message-ID: <12670.c200072351@nixpkgs.nixlore.dev>
In-Reply-To: <12670@nixpkgs.nixlore.dev>
References: <12670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12670#issuecomment-200072351
X-GitHub-Login: ryanartecona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just followed up, and it looks like this is all just because our [current otool package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/otool/default.nix) is just a symlink to `/usr/bin/otool`. In light of that, can we unmark gobject-introspection as broken and instead make an issue to fix the issue in otool (figure out how to compile from source or something)?
