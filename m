From: "Amar1729" <Amar1729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] (wip) init infer at v0.15.0
Date: Sun, 16 Dec 2018 21:27:59 +0000
Message-ID: <52408.c447677432@nixpkgs.nixlore.dev>
In-Reply-To: <52408@nixpkgs.nixlore.dev>
References: <52408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52408#issuecomment-447677432
X-GitHub-Login: Amar1729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- impure path issue on linux - possible related issues:
  - ~explicitly pass glibc #7698~ clang's cmake config does NOT accept `-DGLIBC_LIBRARY` option. in fact using `[ gcc gcc_multi glibc ]` as a linux-specific buildInput just prevents `make` from finding stdenv stuff
  - force cmake to use certain libs: #7141
  - using clang is impuree: #24697
- hope this callout is OK, but I'd like to @lovek323 @raskin @dtzWill , the maintainers of the `llvm` package, to see if they have any ideas from their work writing the actual llvm pkg
