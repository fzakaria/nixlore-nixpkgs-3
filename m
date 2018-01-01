From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jemalloc: disable transparent hugepages by default on ARMv6/7
Date: Mon, 01 Jan 2018 13:32:49 +0000
Message-ID: <33260.c354653579@nixpkgs.nixlore.dev>
In-Reply-To: <33260@nixpkgs.nixlore.dev>
References: <33260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33260#issuecomment-354653579
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think enabling THP on 32-bit ARM is not possible by default, given that it depends on LPAE (and if LPAE is enabled, the kernel won't run on CPUs that lack it):

````
1692 config HAVE_ARCH_TRANSPARENT_HUGEPAGE
1693        def_bool y
1694        depends on ARM_LPAE
````
