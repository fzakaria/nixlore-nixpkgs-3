From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.mozc: build protobuf dependency using clang.
Date: Sat, 02 Apr 2016 06:48:16 +0000
Message-ID: <14373.c204658554@nixpkgs.nixlore.dev>
In-Reply-To: <14373@nixpkgs.nixlore.dev>
References: <14373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14373#issuecomment-204658554
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this seems to be a known incompatibility between g++5 and clang++ at the moment: https://llvm.org/bugs/show_bug.cgi?id=23529
The bug links to a patch that should allow clang++ to support the new g++5 ABI, but it's still under review.  

So for the moment, building C++ dependencies of clang projects using clang as well really seems to be the only solution.
