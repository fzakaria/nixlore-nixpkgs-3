From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bfd, opcodes: Init separate derivations for binutils libraries
Date: Tue, 17 Oct 2017 09:51:14 +0000
Message-ID: <30484.c337179557@nixpkgs.nixlore.dev>
In-Reply-To: <30484@nixpkgs.nixlore.dev>
References: <30484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30484#issuecomment-337179557
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In principle, building the libraries separately is nice, but: 1) The patch will probably make maintaining binutils significantly harder. 2) Applying the patch to binutils would cause a dependency on autoconf/automake during early stdenv bootstrap. 3) I don't really understand the motivation. What is the "combinatorial conditional soup"?
