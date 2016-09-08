From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] texlive: 2015 -> 2016
Date: Thu, 08 Sep 2016 16:34:37 +0000
Message-ID: <16391.c245657653@nixpkgs.nixlore.dev>
In-Reply-To: <16391@nixpkgs.nixlore.dev>
References: <16391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16391#issuecomment-245657653
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that 7k sha512 hashes would take quite a lot of space in nixpkgs (they were in base16 originally, adding ~1 MB). Currently the implementation uses something similar to `fetchzip`, because I wanted the unpacked contents to be fixed-output (as with 2015).

@edolstra: from my point of view it would work well to have `http://tarballs.nixos.org/texlive-2016/${name}.tar.xz`, i.e. "copy the directory as it is". I see a couple of similar references in nixpkgs, but if you only want to support content-addressing for this, I might e.g. add a set of sha1 in base32.
