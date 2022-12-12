From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libclang doesn't respect NIX_CFLAGS_COMPILE
Date: Mon, 12 Dec 2022 01:38:03 +0000
Message-ID: <43366.c1345748915@nixpkgs.nixlore.dev>
In-Reply-To: <43366@nixpkgs.nixlore.dev>
References: <43366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43366#issuecomment-1345748915
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running into this in my attempt to package the Kotlin/Native compiler, which uses both the clang wrapper and libclang, obviously blowing up when libclang is invoked.

Was the plan to introduce patches to emulate the cc-wrapper behavior in libclang itself? Or some kind of LD_PRELOAD hijacking for the entry points, such as `clang_parseTranslationUnit` and friends?
