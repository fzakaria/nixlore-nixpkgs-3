From: "fidergo-stephane-gourichon" <fidergo-stephane-gourichon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: asciidoctor-pdf not accessible
Date: Mon, 05 Feb 2018 15:19:35 +0000
Message-ID: <24293.c363115737@nixpkgs.nixlore.dev>
In-Reply-To: <24293@nixpkgs.nixlore.dev>
References: <24293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24293#issuecomment-363115737
X-GitHub-Login: fidergo-stephane-gourichon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Context

Hello. I'm here considering a migration from python asciidoc that already has custom PDF style, vector-rendered graphviz diagrams in HTML and PDF.

Installed through ruby gems like this:

    gem install --user-install asciidoctor
    gem install --user-install asciidoctor-diagram
    gem install --user-install asciidoctor-pdf --pre

# Same quirks here

After trying a "hello world" document with default backend, since `asciidoctor --help` mentions `-b`, it's natural to do:

    asciidoctor -b pdf asciidoctor_diagram.asciidoc.txt

Alas this fails.
Finding this very issue on github allows to find these working alternatives:

    asciidoctor-pdf asciidoctor_diagram.asciidoc.txt
    asciidoctor -r asciidoctor-pdf -b pdf asciidoctor_diagram.asciidoc.txt

# What's the actual bug?

Is the first failure intended behavior?

If yes, the doc should be fixed.  I can provide patch and pull request.
If no, then the program should be fixed.

Fixing such gotchas should help other people following a similar path.

# Additional information

`asciidoctor --help` says "additional backends are supported via extensions (e.g., pdf, latex)".  Is this actually meant to be a hint to use `-r`?  Perhaps it could be made more explicit, like "add `-r asciidoctor-pdf` to command line" or similar. If that's the way to go, I can provide patch and pull request.

Thank you for your attention.
