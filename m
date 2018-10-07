From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: use correct config for armv7l-hf-multiplatform
Date: Sun, 07 Oct 2018 17:54:32 +0000
Message-ID: <47980.c427672830@nixpkgs.nixlore.dev>
In-Reply-To: <47980@nixpkgs.nixlore.dev>
References: <47980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47980#issuecomment-427672830
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`l` is for little endian, `a` is for the arm variant. Frankly all these names are a mess and both are in wide circulation, but I went with the `a` because the first component is supposed to describe the CPU, not the ABI, and endianness is a matter of modes while `a` is a matter of buying a different chip.

I think the proper answer is given the chaos nixpkgs should support both so I'll go fix the `meta.platforms` check.
