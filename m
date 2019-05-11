From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: add missing perl dependencies for latexindent
Date: Sat, 11 May 2019 01:09:49 +0000
Message-ID: <59537.c491467149@nixpkgs.nixlore.dev>
In-Reply-To: <59537@nixpkgs.nixlore.dev>
References: <59537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59537#issuecomment-491467149
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> +1 for only propagating them reluctantly when other efforts were insufficient :)

Actually the reason for adding dependencies manually was because the use of `lib.closePropagation` is discouraged for some reason. I'm not knowledgeable about Perl, but all imports there seemed unconditional, so I did not expect to be able to cut down any dependencies that way. If that was possible, then those should have been fixed in the relevant perl packages instead. Also, setting dependencies manually is not very maintainable.

Judging from conclusions of #55786 your workaround appears to be an actual canonical solution. Perhaps we should merge it to fix "latexindent" on macOS.
