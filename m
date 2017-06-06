From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLD linker does not have required nixpkgs wrapper script and flags
Date: Tue, 06 Jun 2017 18:26:13 +0000
Message-ID: <24744.c306575206@nixpkgs.nixlore.dev>
In-Reply-To: <24744@nixpkgs.nixlore.dev>
References: <24744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24744#issuecomment-306575206
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming the relevant linker options have the same syntax, I'd expect that the same wrapping approach should work.  The way cc-wrapper is written now, I'd suggest to first try adding an option that makes it include `ld.lld`.  (And maybe an option to make it the default `ld`, though I don't know if that's the standard way to exchange linkers.)
