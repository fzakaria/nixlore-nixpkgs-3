From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: fix doCheck properly, cleanup
Date: Fri, 11 Dec 2015 10:09:52 +0000
Message-ID: <11527.c163898575@nixpkgs.nixlore.dev>
In-Reply-To: <11527@nixpkgs.nixlore.dev>
References: <11527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11527#issuecomment-163898575
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm thinking of doing checks only when building the interactive version (by default). Reasoning: lighten the stdenv-bootstrapping process (dependency- and CPU-wise); the unchecked one should "only" be used indirectly, to (re-)generate docs for our packages. Any comments?
