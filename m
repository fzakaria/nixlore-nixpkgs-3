From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support libGL in non-NixOS Nixpkgs
Date: Tue, 28 May 2019 20:28:35 +0000
Message-ID: <62169.c496676660@nixpkgs.nixlore.dev>
In-Reply-To: <62169@nixpkgs.nixlore.dev>
References: <62169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62169#issuecomment-496676660
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is not really libGL but all the other libraries that the libGL needs. It may expect a specific version of libstdc++, libdrm, etc.. For such libraries (assuming they are even found), either a library from the host system or from nix is going to be loaded first, and when some code from the other "world" needs it it will get the wrong library.

I think there is no solution to make this just magically work, without this risk with library versions. One thing that may look like it could work is `dlmopen` but is actually not useful for this use case with the current implementation (see https://sourceware.org/glibc/wiki/LinkerNamespaces).
