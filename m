From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asciidoctor: include the asciidoctor-epub3 gem
Date: Wed, 17 Jul 2019 01:53:31 +0000
Message-ID: <64298.c512068995@nixpkgs.nixlore.dev>
In-Reply-To: <64298@nixpkgs.nixlore.dev>
References: <64298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64298#issuecomment-512068995
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This had the effect of breaking the default NixOS configuration on armv6l and armv7l, because it pulls Java into the build-time closure through epubcheck. Java has been broken on these platforms for quite a while, and this PR simply made the issue obvious.

On the other hand, this is the only usage of Java in a basic NixOS system, and pulls in many other dependencies (at build time, so binary cache users are not affected), so I am wondering if we want to disable epubcheck by default. I can't decide whether this is a good idea, or if we are better having a more fully featured package. Is there any specific use-case that needs epubcheck?
