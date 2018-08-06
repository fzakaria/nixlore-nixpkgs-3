From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: dont inconditionnally include glibc
Date: Mon, 06 Aug 2018 15:56:03 +0000
Message-ID: <44538.c410757373@nixpkgs.nixlore.dev>
In-Reply-To: <44538@nixpkgs.nixlore.dev>
References: <44538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44538#issuecomment-410757373
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libc has disappeared from the include folder so it seems a success in that regard but when using clang, I get a /nix/store/XXX-compiler-rt thing in the include pathsm not sure what it is/if it is LGTM (shouldn't imho) so the fix might not be complete. 
Anyway what about always defaulting withLinuxHeaders to true when compiling glibc. Seems to solve a real problem but I fear that can be a problem on non-linux distribs.
I will rebase on staging at some point.
