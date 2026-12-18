From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: claude-code: wrapper's LD_LIBRARY_PATH leaks into every command Claude Code runs and breaks programs built against an older glibc
Date: Fri, 18 Dec 2026 09:56:59 +0000
Message-ID: <583171.c7836948761@nixpkgs.nixlore.dev>
In-Reply-To: <583171@nixpkgs.nixlore.dev>
References: <583171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583171#issuecomment-7836948761
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this on x86_64-linux (nixos-unstable at 23bf3288d87f, claude-code 2.1.347, glibc 2.44).

A shorter reproducer that does not need Playwright: in a Claude Code session, `nix shell nixpkgs/nixos-25.05#alsa-utils -c aplay --version` fails because the inherited `libasound.so.2` from alsa-lib 1.2.16.1 needs `GLIBC_2.43`, and with `env -u LD_LIBRARY_PATH` in front it prints the version.
