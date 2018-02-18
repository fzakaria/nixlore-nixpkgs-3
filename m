From: "hlandau" <hlandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross-compiling native gcc for AArch64 fails with "unable to emulate HF" error
Date: Sun, 18 Feb 2018 13:58:45 +0000
Message-ID: <35106.c366518031@nixpkgs.nixlore.dev>
In-Reply-To: <35106@nixpkgs.nixlore.dev>
References: <35106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35106#issuecomment-366518031
X-GitHub-Login: hlandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is related to https://github.com/NixOS/nixpkgs/pull/35091. Essentially what it's trying to compile here is a native gcc for AArch64 (i.e. gcc with build=x86_64, host=aarch64, target=aarch64), which obviously can't be used to cross-compile Linux for AArch64.

I tried applying the fix in https://github.com/NixOS/nixpkgs/pull/35091 and Linux built successfully, so that's nice.

Still, it should be possible to cross-compile a native gcc for AArch64, so this issue still stands.
