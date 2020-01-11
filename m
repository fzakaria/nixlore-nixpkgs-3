From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of sha1 for fixed-output derivations in nixpkgs
Date: Sat, 11 Jan 2020 08:51:04 +0000
Message-ID: <77238.c573296887@nixpkgs.nixlore.dev>
In-Reply-To: <77238@nixpkgs.nixlore.dev>
References: <77238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77238#issuecomment-573296887
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**texlive**: it has one "sha1 =" string but the code is generic &ndash; `pkgs/tools/typesetting/tex/texlive/fixedHashes.nix` has over 8k sha1 hashes.  I haven't looked into complications when generating these, but if I look right, the file's size would increase roughly 460k -> 624k. (Seems acceptable, I suppose, given the circumstances.)
