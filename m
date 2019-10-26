From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vbam: 2.1.3 -> 2.1.4
Date: Sat, 26 Oct 2019 11:08:46 +0000
Message-ID: <71981.c546593132@nixpkgs.nixlore.dev>
In-Reply-To: <71981@nixpkgs.nixlore.dev>
References: <71981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71981#issuecomment-546593132
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to build on aarch64-linux due to an asm fragment which doesn't support ARM. Should the platform be set to only allow x86_64?

```
/build/source/src/filters/xBRZ/xbrz.cpp: In function '(anonymous namespace)::ColorDistanceUnbufferedARGB::dist(unsigned int, unsigned int, double)':
/build/source/src/filters/xBRZ/xbrz.cpp:70:33: error: impossible constraint in 'asm'
     __asm__ ("fsqrt" : "+t" (n));
                                 ^
```
