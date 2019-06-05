From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciidoctor: 1.5.7.1 -> 2.0.10
Date: Wed, 05 Jun 2019 15:29:02 +0000
Message-ID: <62707.c499133217@nixpkgs.nixlore.dev>
In-Reply-To: <62707@nixpkgs.nixlore.dev>
References: <62707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62707#issuecomment-499133217
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, small question: why did you remove asciidoctor-latex?

Ah, I said why I didn't feel bad about dropping it, but not why I had to: it specifies an old version of `asciidoctor` in its gemspec. I don't know if there's a way to override it's version constraints, but I couldn't get `bundix` to work for me with it included. Also, I think the internals of `asciidoctor` changed a fair bit in 2.0, which is likely to affect plugins that aren't explicitly updated.
