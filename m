From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add/Update python packages
Date: Thu, 18 Jul 2019 17:34:30 +0000
Message-ID: <64962.c512914081@nixpkgs.nixlore.dev>
In-Reply-To: <64962@nixpkgs.nixlore.dev>
References: <64962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64962#issuecomment-512914081
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-DCMAKE_CXX_COMPILER=clang++` I think this is your issue, it's using a compiler that will use the c++ stdlib which is why you can't find `<stdio.h>` because in libstdc++ this is `<cstdio.h>`

I feel asleep yesterday and wasn't able to get around to doing my own testing.  :(
