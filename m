From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice starts with warnings
Date: Sun, 13 May 2018 16:13:35 +0000
Message-ID: <39831.c388638047@nixpkgs.nixlore.dev>
In-Reply-To: <39831@nixpkgs.nixlore.dev>
References: <39831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39831#issuecomment-388638047
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for assumptions — well I do expect people to run different things in different environments, so I never try to look up what people used last time.

I was a bit brief with my scoping claim — sorry if it sounded rude, I didn't want to say you were saying or doing something wrong, just that some of your points probably need an additional issue with a different scope for discussing tradeoffs.

I hope that my wrapper is either an improvement or a no-op for every case; I think some cases it helps with are more likely outside NixOS, but no idea. It is cheap to rebuild, so anything that seems related to LibreOffice can be merged into it without too much risk.

As a quick test: if you run `perl -e 'print "1\n"'`, what happens? Best case: it prints 1 and nothing else. Worst case (what I get with `LOCALE_ARCHIVE= `): ir complains about locales.

Does you NixOS configuration contain anything about locale? Like `supportedLocales`, which seem to default to `"all"` but may be restricted in configuration?
