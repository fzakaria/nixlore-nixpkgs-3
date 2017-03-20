From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to build with clang 4.0?
Date: Mon, 20 Mar 2017 13:15:40 +0000
Message-ID: <24115.c287755447@nixpkgs.nixlore.dev>
In-Reply-To: <24115@nixpkgs.nixlore.dev>
References: <24115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24115#issuecomment-287755447
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep in mind that the libc++ in 3.8 and above broke a bunch of c++ builds (supposedly more standards-compliant!) so a few packages will break. I've been fixing them because we're moving the Darwin stdenv to LLVM 4 and I want the upgrade to go smoothly, but there are still some known breakages.

Also, for historical reasons, most LLVM-specific package adjustments are conditioned on `stdenv.isDarwin` rather than `stdenv.cc.isClang`, so some packages might have LLVM fixes but you might not get them.
