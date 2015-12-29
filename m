From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Require libstdc++.so.6
Date: Tue, 29 Dec 2015 12:18:47 +0000
Message-ID: <11915.c167777242@nixpkgs.nixlore.dev>
In-Reply-To: <11915@nixpkgs.nixlore.dev>
References: <11915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11915#issuecomment-167777242
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel I am either missing something or looking at a chicken-and-egg-problem.

If gradle needs itself to build itself, instead of using the downloaded binary gradle directly, nixpkgs could use it to build its own gradle from source. That's the standard bootstrapping approach, and we use it in nixpkgs in several places.

> libstdc++.so.6 is part of gcc, is it not?

Yes, I'd use `${stdenv.cc.cc}/lib/libstdc++.so.6` as this path works on darwin as well (provided by clang).
