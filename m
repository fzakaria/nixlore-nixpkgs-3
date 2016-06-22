From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GCC: darwin support
Date: Wed, 22 Jun 2016 06:15:29 +0000
Message-ID: <16355.c227653252@nixpkgs.nixlore.dev>
In-Reply-To: <16355@nixpkgs.nixlore.dev>
References: <16355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16355#issuecomment-227653252
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is about ELF, really. The build scripts mainly change RPATH and interpreter, and it appears the Darwin executable format [_does_ support](http://stackoverflow.com/a/9263735/587396) those concepts, so what about creating a simple patchelf script for Darwin that's just a wrapper around `otool` to share the most commonly used part of CLI with other platforms?
