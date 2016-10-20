From: "dipinhora" <dipinhora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 2016-07-26 -> 0.5.1
Date: Thu, 20 Oct 2016 16:03:33 +0000
Message-ID: <19457.c255150231@nixpkgs.nixlore.dev>
In-Reply-To: <19457@nixpkgs.nixlore.dev>
References: <19457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19457#issuecomment-255150231
X-GitHub-Login: dipinhora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a known issue with Virtualbox and Pony (see https://github.com/ponylang/ponyc/blob/master/README.md#virtualbox) that causes an "Illegal instruction" error. Are you running in Virtualbox?

There's also an edge case around AVX2/AVX512 and llvm 3.8 that causes an "Illegal instruction" error (see https://github.com/ponylang/ponyc/issues/1176). Are you on a non-Xeon Skylake CPU?

Also, you didn't mention, are you building on Linux? Mac OS? NixOS? I only tested on Mac OS 10.10.5 and Ubuntu on AWS.
