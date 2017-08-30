From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can a binary that link to hard-code path libraries be wrap/patch to make it able to run?
Date: Wed, 30 Aug 2017 15:34:53 +0000
Message-ID: <28745.c326029479@nixpkgs.nixlore.dev>
In-Reply-To: <28745@nixpkgs.nixlore.dev>
References: <28745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28745#issuecomment-326029479
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to change the dynamic linker. Try `patchelf --interpreter <path to interpreter>` - [typically (from a nix derivation)](https://github.com/NixOS/nixpkgs/search?utf8=✓&q=patchelf+--interpreter&type=) `"$(cat $NIX_CC/nix-support/dynamic-linker)"`, but if you're doing things manually, you can just copy the interpreter from some other program.
