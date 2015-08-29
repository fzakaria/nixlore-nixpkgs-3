From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvs-fast-export: don't link against librt
Date: Sat, 29 Aug 2015 16:53:44 +0000
Message-ID: <9526.c136009141@nixpkgs.nixlore.dev>
In-Reply-To: <9526@nixpkgs.nixlore.dev>
References: <9526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9526#issuecomment-136009141
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that calling gcc with `-pthread` (c.f. `-lpthread`) already sets this up appropriately. I think the reason `-lrt` is in the upstream makefile is that `clock_gettime()` is used, and prior to `glibc-2.17` you needed to link against `librt` to get that symbol. With more recent `glibc` this is no longer the case.
