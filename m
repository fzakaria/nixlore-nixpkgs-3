From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lsp-plugins: 1.1.9 -> 1.1.10
Date: Mon, 19 Aug 2019 21:25:30 +0000
Message-ID: <66963.c522760140@nixpkgs.nixlore.dev>
In-Reply-To: <66963@nixpkgs.nixlore.dev>
References: <66963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66963#issuecomment-522760140
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on aarch64.

```
In file included from /build/source/include/dsp/dsp.h:11:0,
                 from aarch64.cpp:8:
/build/source/include/dsp/arch/aarch64/features.h:73:45: error: 'HWCAP_ASIMDFHM' was not declared in this scope
     #define HWCAP_AARCH64_ASIMDFHM          HWCAP_ASIMDFHM
                                             ^
/build/source/include/common/types.h:109:41: note: in definition of macro 'IF_ARCH_AARCH64'
     #define IF_ARCH_AARCH64(...)        __VA_ARGS__
                                         ^~~~~~~~~~~
aarch64.cpp:106:11: note: in expansion of macro 'HWCAP_AARCH64_ASIMDFHM'
         { HWCAP_AARCH64_ASIMDFHM, "ASIMDFHM" },
           ^~~~~~~~~~~~~~~~~~~~~~```
