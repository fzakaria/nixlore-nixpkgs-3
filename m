From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cycle detected in Darwin->Linux cross GCC
Date: Tue, 16 Jun 2020 13:39:12 +0000
Message-ID: <88213.c644772154@nixpkgs.nixlore.dev>
In-Reply-To: <88213@nixpkgs.nixlore.dev>
References: <88213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88213#issuecomment-644772154
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was only compiling OS-level things that are linked in a way, where this apparently does not surface. But I can reproduce the issue.

Could this be a linker issue? When I cross-compile down to `.o`, then copy the object files to a Linux box and link there, everything works. The resulting binary has no runpath set. Linking on macOS using cross-bintools results in the broken runpath and the binary does not work.
