From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.libunwind: fix install phase
Date: Thu, 15 Dec 2016 03:48:04 +0000
Message-ID: <21003.c267231471@nixpkgs.nixlore.dev>
In-Reply-To: <21003@nixpkgs.nixlore.dev>
References: <21003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21003#issuecomment-267231471
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hash is definitely not right. "http://www.opensource.apple.com/tarballs/libunwind/libunwind-35.3.tar.gz" has hash 0miffaa41cv0lzf8az5k1j1ng8jvqvxcr4qrlkf3xyj479arbk1b not 16nhx2pahh9d62mvszc88q226q5lwjankij276fxwrm8wb50zzlx.

The cache for this is not the correct source:

https://cache.nixos.org/nar/0m7b3lfky3m7w9f6z1b7b48wkhkkqxgvyas0m6s4ylbzdfvf0cvw.nar.xz

vs

https://opensource.apple.com/source/libunwind/libunwind-35.3/


It looks like it's trying to build some other libunwind version.
