From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gf2x: disable hardware-specific code
Date: Mon, 20 Aug 2018 08:35:26 +0000
Message-ID: <45299.c414240280@nixpkgs.nixlore.dev>
In-Reply-To: <45299@nixpkgs.nixlore.dev>
References: <45299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45299#issuecomment-414240280
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, cherry-picks themselves were easy enough, getting the same expression as on nixpkgs master, but the one adding this option resulted into a build error, so I dropped the effort for now :-/
```
In file included from check_small_size.c:7:0:
../lowlevel/mul2t.c:43:2: error: #error "This code needs sse-2 support"
 #error "This code needs sse-2 support"
```

https://github.com/vcunat/nixpkgs/commits/p/gf2x-18.03
