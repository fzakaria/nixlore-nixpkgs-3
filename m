From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Keep libgcc_s.so.1 around in the glibc out dir
Date: Tue, 12 Aug 2014 08:51:25 +0000
Message-ID: <3548.c51888839@nixpkgs.nixlore.dev>
In-Reply-To: <3548@nixpkgs.nixlore.dev>
References: <3548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3548#issuecomment-51888839
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not the correct thing to do. It makes programs use the `libgcc_s.so` from the bootstrap gcc, which is some ancient version of gcc. Instead it should use the one from the regular gcc. But that creates a cyclic dependency (because glibc is built before gcc), which is why we're not doing it.
