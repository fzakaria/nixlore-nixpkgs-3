From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling LLVM fails because llvm-tblgen must be run.
Date: Wed, 25 Apr 2018 19:27:43 +0000
Message-ID: <39170.c384405978@nixpkgs.nixlore.dev>
In-Reply-To: <39170@nixpkgs.nixlore.dev>
References: <39170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39170#issuecomment-384405978
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay.

I know I've approached this a few ways-- here's one that might have useful bits (this branch was never meant to be public, but just pushed in case useful... apologies for hackery and such O:))

https://github.com/dtzWill/nixpkgs/commits/experimental/cross-llvm

Relevant to this issue in particular, it tries to avoid having to do full builds of LLVM on the buildPlatform just to get the tables generated for the LLVM you care about-- in particular, introduces special derivations that build **just** tablegen.  I also added a dummy `llvm-config`-- which actually I think was explored in Nixpkgs at some point? Not sure.

Anyway hope this helps, LMK if you have any questions.
