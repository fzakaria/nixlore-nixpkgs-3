From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Never put `buildInputs` and `propagatedBuildInputs` on the PATH
Date: Fri, 18 Aug 2017 13:45:05 +0000
Message-ID: <28325.c323357715@nixpkgs.nixlore.dev>
In-Reply-To: <28325@nixpkgs.nixlore.dev>
References: <28325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28325#issuecomment-323357715
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run into this a surprising amount, especially when building LLVM-based tools (things that look for LLVM and Clang headers).  I can imagine it's even more painful for cross-compilation.  Because it's amusing terrible--  my solution usually is to add 'stdenv.cc' as an input, being careful to order it so that the right CC appears in PATH first...  :sob:
