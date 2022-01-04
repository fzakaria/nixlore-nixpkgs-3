From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable debug symbols for all packages
Date: Tue, 04 Jan 2022 03:50:20 +0000
Message-ID: <18530.c1004508903@nixpkgs.nixlore.dev>
In-Reply-To: <18530@nixpkgs.nixlore.dev>
References: <18530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18530#issuecomment-1004508903
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Want to chime in here.

I went through the process of building _glibc_ with debug symbols to triage a linker error.
The documentation in https://nixos.wiki/wiki/Debug_Symbols was amazing; as an aside it should definitely work it's way into the official documentation.

I definitely agree that conflating building by default all debug symbols and whether or not to store them are two separate things.
Having _potential_ automatic debug symbols for NixOS / Nix would be such a game changer, and would also highlight the power of the fact that it's a source based build system.

Perhaps even the $$ discussion can be revisited. Hopefully after the years since this ticket has been open, the monetary outlook and funding of NixOS is different and this can be reviewed.

Doing this for only x68-64 to start is also extremely sensible.

Two improvements I could see as well:
1. enableDebugging that also perhaps turns off "separateDebugInfo". Sometimes it's easier just to have it in the binary
2. enableDebugging that also applies itself transitively to all build dependencies of the package.

<3
