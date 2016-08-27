From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: 3.8.0 -> 3.9.0
Date: Sat, 27 Aug 2016 16:58:56 +0000
Message-ID: <18007.c242928327@nixpkgs.nixlore.dev>
In-Reply-To: <18007@nixpkgs.nixlore.dev>
References: <18007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18007#issuecomment-242928327
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to release candidate 3, and fixed the problems with lldb.  Apparently all of [LLVM is built without RTTI](http://lists.llvm.org/pipermail/lldb-dev/2014-January/003160.html), and the half-broken standalone lldb build doesn't pick that up.  Just adding `-fno-rtti` fixed the lldb build.
