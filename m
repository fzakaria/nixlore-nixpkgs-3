From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapCC should use buildPackages
Date: Tue, 26 Jun 2018 05:28:29 +0000
Message-ID: <42601.c400183316@nixpkgs.nixlore.dev>
In-Reply-To: <42601@nixpkgs.nixlore.dev>
References: <42601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42601#issuecomment-400183316
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now, compilers and binutils are wrapped with libraries from the *next* stage (`targetPackages`), and `stdenv`s take all their tools from the previous stage (`buildPackages`). For the moment I think it's easiest to continue with that. But a super early cross attempt of mine https://github.com/NixOS/nixpkgs/pull/21268 put the wrapper in the middle stage instead.

Once `libc` is not special I was thinking it would be a good time to revisit such things.
