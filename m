From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: If you call wrapProgram twice on the same program, it breaks
Date: Tue, 09 Jun 2020 03:21:10 +0000
Message-ID: <11586.c641004184@nixpkgs.nixlore.dev>
In-Reply-To: <11586@nixpkgs.nixlore.dev>
References: <11586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11586#issuecomment-641004184
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We solved this problem for execline by using a C wrapper, because ELF -> Shebang -> ELF -> Shebang -> …  works even on macOS: https://github.com/NixOS/nixpkgs/pull/71357

Maybe this approach could be generalized, or makeWrapper could always be a binary on macOS.
I’d advise against making it a binary always however, because it hurts debuggability.
