From: "dudebout" <dudebout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs: add an option to install the C source
Date: Tue, 27 Sep 2016 00:30:00 +0000
Message-ID: <18985.c249735833@nixpkgs.nixlore.dev>
In-Reply-To: <18985@nixpkgs.nixlore.dev>
References: <18985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18985#issuecomment-249735833
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same idea, different implementation. Advantages of the implementation in this PR:
- puts the C source at the same level as the associated elisp source
- does not store C source inside a site-lisp directory
- uses the upstream `tags` Makefile target instead of reimplementing it
- does not use the emacs extension mechanism (package.el / emacsWithPackages) to present a core element of emacs
- does not create an artificial version number (1.0.0)
- does not set the `source-directory` variable since its documented purpose is different: `Directory in which Emacs sources were found when Emacs was built.`
- uses `.dir-locals.el` files to automatically recognize the TAGS file in the source directories
