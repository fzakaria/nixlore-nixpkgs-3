From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swipl: 8.1.4 -> 8.1.15
Date: Thu, 10 Oct 2019 16:14:29 +0000
Message-ID: <70720.c540661031@nixpkgs.nixlore.dev>
In-Reply-To: <70720@nixpkgs.nixlore.dev>
References: <70720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70720#issuecomment-540661031
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this isn't able to build on darwin
```
/tmp/nix-build-swi-prolog-8.1.15.drv-0/swipl-devel/packages/ssl/cryptolib.c:60:25: error: invalid application of 'sizeof' to an incomplete type 'EVP_MD_CTX' (aka 'struct evp_md_ctx_st')
{ return OPENSSL_zalloc(sizeof(EVP_MD_CTX));
```
I wonder if we should mark it linux only, or use a gcc toolchain...
