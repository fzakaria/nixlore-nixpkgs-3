From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Reduce AsciiDoctor closure size
Date: Wed, 04 Mar 2020 16:40:00 +0000
Message-ID: <77149.c594650406@nixpkgs.nixlore.dev>
In-Reply-To: <77149@nixpkgs.nixlore.dev>
References: <77149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77149#issuecomment-594650406
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've taken a closer look and it appears that the gems are indeed
required for asciidoctor-diagram, on all Rubies, because it runs a Java
process.

So for now we should revert 1ac11cc1c1858af1cef725d68cacf7102366e588.

Then, we should look into making all the AsciiDoctor plugins optional,
so the large size of asciidoctor-diagram doesn't affect people who don't
need to use it.
