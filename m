From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gcc-wrapper: Correctly handle response files.
Date: Mon, 18 Aug 2014 09:57:40 +0000
Message-ID: <3654.c52472310@nixpkgs.nixlore.dev>
In-Reply-To: <3654@nixpkgs.nixlore.dev>
References: <3654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3654#issuecomment-52472310
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I'm not so sure about this. It complicates gcc-wrapper (which is already an ugly hack) quite a bit.

The only reason why we need this (I think) is for the automatic addition of `-rpath` flags in ld-wrapper. Wouldn't it be cleaner to patch this into binutils? (I.e., have `ld` add a RPATH entry for every dynamic library used in the link.) Then ld-wrapper becomes pretty much unnecessary.
