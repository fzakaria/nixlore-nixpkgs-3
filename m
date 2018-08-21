From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Use Nix-builtin fetchurl where possible
Date: Tue, 21 Aug 2018 09:41:51 +0000
Message-ID: <41147.c414615724@nixpkgs.nixlore.dev>
In-Reply-To: <41147@nixpkgs.nixlore.dev>
References: <41147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41147#issuecomment-414615724
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a few things missing in builtin fetchurl:

* Mirror support. (It does already have support for content-addressed mirrors so maybe this is not a big deal.)

* Support for unpacking tarballs/zipfiles. This would allow it so handle most `fetchzip`-based functions like `fetchFromGitHub`. Currently it can only unpack NARs. (The alternative is to merge impure derivation support, since then the result of `fetchurl` can be impure so long as its output is only used by a fixed-output derivation like an unpacker.)
