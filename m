From: "SquircleSpace" <SquircleSpace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add some documentation for quicklisp packages
Date: Tue, 11 Jul 2017 03:00:36 +0000
Message-ID: <26747.c314309455@nixpkgs.nixlore.dev>
In-Reply-To: <26747@nixpkgs.nixlore.dev>
References: <26747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26747#issuecomment-314309455
X-GitHub-Login: SquircleSpace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the documentation, I was able to run the quicklisp-to-nix program and generate nix expressions for packages I'm interested in.  However, I found that some of the resulting nix expressions for pre-existing quicklisp-to-nix packages were missing some dependencies.  As in, running quicklisp-to-nix on nixpkgs as it is today (no modifications) results in some packages losing dependency information.  Some packages still had correct dependencies.  I dug into it a bit more and I found that quicklisp itself wasn't listing dependencies correctly.  For example,
`(ql-dist:required-systems (ql-dist:find-system "qmynd")) ; => nil`
But if you look at the [quickdocs](http://quickdocs.org/qmynd/) (or try to install qmynd) you'll find it actually depends on multiple packages.  However, when installing qmynd, I noticed that quicklisp was repeatedly trying to load qmynd and then stopping to install one of its dependencies.  I think quicklisp might be installing dependencies when they are found to be missing rather than installing them upfront.

@7c6f434c Have I followed the directions incorrectly, or has quicklisp changed its behaviors?
