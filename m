From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slic3r: fix build with gcc6
Date: Fri, 08 Sep 2017 02:41:58 +0000
Message-ID: <28996.c327983713@nixpkgs.nixlore.dev>
In-Reply-To: <28996@nixpkgs.nixlore.dev>
References: <28996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28996#issuecomment-327983713
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why things changed with the perl build process causing it to use ld instead of gcc (nothing changed in this package that I can tell), but adding `export LD=$CXX` to the buildPhase fixes the build. This is ready to merge.
