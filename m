From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv fails to build on darwin
Date: Wed, 01 Jun 2016 01:00:19 +0000
Message-ID: <15881.c222864842@nixpkgs.nixlore.dev>
In-Reply-To: <15881@nixpkgs.nixlore.dev>
References: <15881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15881#issuecomment-222864842
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I definitely know that in the past I've been annoyed at CMake for trying to be too clever, so patches to it that make it less clever are great in my book.

The patch overrides any attempt by any CMake module to do anything whatsoever to the RPATH. I did this for Qt because Qt's CMake modules are fundamentally incompatible with multiple outputs because of things they do with RPATH. However, it also stops packages _written by people who know what they're doing with CMake_ from doing smart things with RPATH. Like LLVM.
