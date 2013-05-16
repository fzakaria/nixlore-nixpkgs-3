From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use requireFile instead of fetchurl for jdk6-linux
Date: Thu, 16 May 2013 09:22:42 +0000
Message-ID: <537.c17990333@nixpkgs.nixlore.dev>
In-Reply-To: <537@nixpkgs.nixlore.dev>
References: <537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537#issuecomment-17990333
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't have `meta.platforms` so it shouldn't even attempt to evaluated (unless it's used somewhere else).

But I think this https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/default.nix#L19 is what prevents hydra from evaluating anything with "unfree" license. The hydra.nixos.org seems to use that, e.g. look at evaluation errors in http://hydra.nixos.org/jobset/nixpkgs/trunk . (_Some people pointlessly combine "unfree" license with meta.platforms, although I must admit that the meta.platforms name doesn't exactly correspond to how hydra uses it._)
