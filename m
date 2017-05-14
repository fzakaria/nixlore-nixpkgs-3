From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.6 depends on ld at run-time
Date: Sun, 14 May 2017 08:28:47 +0000
Message-ID: <25763.c301298234@nixpkgs.nixlore.dev>
In-Reply-To: <25763@nixpkgs.nixlore.dev>
References: <25763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25763#issuecomment-301298234
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Within Nixpkgs we do not use `ctypes` and patch all code that uses it to use a fixed path to a library instead. However, I can imagine we should support this, especially for those working with non-Nix-managed Python packages.

Adding `binutils` does add 26 MB to the closure size, and it would require wrapping the Python interpreter which I prefer not to. Adding those other programs you mention would make the closure size even larger.

How about we instead patch the interpreter to error when none of these programs are on PATH?
