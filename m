From: "boronine" <boronine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildPerlModule` broken on Darwin due to shebang character limit
Date: Fri, 23 Feb 2018 21:03:15 +0000
Message-ID: <35353.c368137771@nixpkgs.nixlore.dev>
In-Reply-To: <35353@nixpkgs.nixlore.dev>
References: <35353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35353#issuecomment-368137771
X-GitHub-Login: boronine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to have fixed the bug, but stumbled upon an unrelated Perl/Darwin bug which stops me properly testing my fix. Going to try to tackle that first, or make another issue if I can't.

If someone is interested in the shebang issue in the meantime, see my branch here where I am using `wrapProgram` to inject dependencies via environment variable `PERL5LIB`: https://github.com/boronine/nixpkgs/commit/b011dfad042cea19d0b123ccd81d22a4582cd0d5
