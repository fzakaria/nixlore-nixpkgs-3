From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tetex: mark as broken, migrate packages to texlive
Date: Mon, 30 Jan 2017 17:41:32 +0000
Message-ID: <22279.c276132105@nixpkgs.nixlore.dev>
In-Reply-To: <22279@nixpkgs.nixlore.dev>
References: <22279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22279#issuecomment-276132105
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I acutally can't get `asciidoc` or `a2x` working with the latex backend as it is now (even when building `asciidoc-full`), so I'm not sure how to test my changes. 

I get this error using `asciidoc`:
```
$ ./result/bin/asciidoc --backend=latex test.asciidoc 
asciidoc: WARNING: test.asciidoc: line 4: missing section: [source-filter-style]
asciidoc: FAILED: test.asciidoc: line 4: malformed section entry: template::[source-filter-style]
```
and this with `a2x`:
```
$ PATH=$PATH:$PWD/result/bin ./result/bin/a2x --backend=latex test.asciidoc
a2x: ERROR: missing latex backend
```
