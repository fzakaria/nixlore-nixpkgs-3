From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow using LLVM for cross compilation toolchain
Date: Sat, 16 Feb 2019 00:01:32 +0000
Message-ID: <55750.c464254513@nixpkgs.nixlore.dev>
In-Reply-To: <55750@nixpkgs.nixlore.dev>
References: <55750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55750#issuecomment-464254513
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of `useLLVM`, could we have like something more structured? E.g. `*Platform.{cc, bintools} = {"gnu", "llvm", "cctools" /* just for cc */ }` that would be defaulted and everything like the `lib` attribute that exists today? That would support the full combinatorial explosion of use-cases.
