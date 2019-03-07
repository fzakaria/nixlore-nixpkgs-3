From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_8: rc2 -> rc3
Date: Thu, 07 Mar 2019 21:07:27 +0000
Message-ID: <56798.c470694372@nixpkgs.nixlore.dev>
In-Reply-To: <56798@nixpkgs.nixlore.dev>
References: <56798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56798#issuecomment-470694372
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is blocking on diagnostic test failure when built w/musl-- initial investigation points to a bug in LLVM that occurs with or without musl (valgrind, hashmap update-while-modifying-and-invalidating bug I think?) but only causes noticeable corruption w/musl.

I haven't had a chance to chase this down, and am kinda hoping whatever it is (the above might not be correct for whatever reason) will be fixed in the next RC.... if it hasn't already O:).
