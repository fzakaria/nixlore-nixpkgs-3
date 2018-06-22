From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_haskell:_make_generic_builder_follow_compiler?= =?utf-8?q?=E2=80=99s_shared_config?=
Date: Fri, 22 Jun 2018 09:15:51 +0000
Message-ID: <42311.c399378341@nixpkgs.nixlore.dev>
In-Reply-To: <42311@nixpkgs.nixlore.dev>
References: <42311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42311#issuecomment-399378341
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My understanding is that if your compiler wasn't compiled with "enableShared", setting "enableSharedLibraries" to true, will break things.

I see an argument to be made that you'd *want* things to break in that case. The `enableShared` default in the generic builder can be viewed as expressing a policy that compilers ought to fulfill and if someone uses the generic builder with a compiler that does not fulfill that policy then you ought to pass a proper `enableShared` setting along your custom compiler. That approach makes these choices more *explicit*, whereas the new scheme that @Ericson2314 chose to merge without waiting for my review makes this choice implicit.
