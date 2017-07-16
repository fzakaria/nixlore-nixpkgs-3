From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixpkgs: poor mans doc blocks wip / rfc / etc
Date: Sun, 16 Jul 2017 09:15:41 +0000
Message-ID: <27394.c315596192@nixpkgs.nixlore.dev>
In-Reply-To: <27394@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394#issuecomment-315596192
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Theoretically, nix could be extended to parse documentation comments and expose them via some `builtins.getDoc`.  I don't expect that to be a very difficult change, but certainly not as easy as what you did.

Syntax within the docs seem a partially independent topic.  Maybe it would be simpler to read if we didn't solve syntax at nix layer (i.e. write just string lines) and left parsing to the docs generator, perhaps some standard format (markdown, asciidoc, ...).
