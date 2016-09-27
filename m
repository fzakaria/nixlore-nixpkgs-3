From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create top-level fonts namespace
Date: Tue, 27 Sep 2016 15:37:02 +0000
Message-ID: <18928.c249903202@nixpkgs.nixlore.dev>
In-Reply-To: <18928@nixpkgs.nixlore.dev>
References: <18928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18928#issuecomment-249903202
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, thinking about this a bit more, I'm not sure if putting fonts in a separate set is a good idea. We've generally not used attribute sets to partition packages, e.g. we don't put all compilers in a `compilers` attribute set. The reason is that it creates a taxonomy problem. For example, the `ghostscript` package provides fonts, so should it be included in the `fonts` set? (In fact, the hierarchical filesystem structure of Nixpkgs has exactly this problem, but that's not directly visible to users.)

The use of sets also makes it harder to guess the name of a package. E.g. if you know about the existence of package `foo`, you might expect that `nix-env -iA nixpkgs.foo` installs it, but instead you have to do `nix-env -iA nixpkgs.<some prefix>.foo`.
