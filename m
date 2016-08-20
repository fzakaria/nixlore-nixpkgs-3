From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Printing with java applications does not work (cups)
Date: Sat, 20 Aug 2016 21:01:31 +0000
Message-ID: <17876.c241223484@nixpkgs.nixlore.dev>
In-Reply-To: <17876@nixpkgs.nixlore.dev>
References: <17876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17876#issuecomment-241223484
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed on IRC, the cause is that OpenJRE tries to `dlopen` CUPS libraries. Because it's not linked to them, the operation fails. This can be workarounded by adding `${cups.out}/lib` to `LD_LIBRARY_PATH` for now.

The question is how do we proceed from here: do we want to link JRE to CUPS? This would increase its closure size, and it remains a question how popular printing on Java is to link unconditionally. On the other hand, this functionality is assumed to work in Java out of the box and a user might be surprised to find out that (s)he needs to meddle with `LD_LIBRARY_PATH` to run a perfectly pure Java code.

Maybe we want to create some kind of wrapper around `java` with various dependencies so that people would install it instead...
