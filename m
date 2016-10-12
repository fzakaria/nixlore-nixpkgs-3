From: "vklquevs" <vklquevs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile: Populate LD_LIBRARY_PATH to load shared libraries
Date: Wed, 12 Oct 2016 18:49:20 +0000
Message-ID: <19493.c253303285@nixpkgs.nixlore.dev>
In-Reply-To: <19493@nixpkgs.nixlore.dev>
References: <19493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19493#issuecomment-253303285
X-GitHub-Login: vklquevs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, OK. I've just had a look at what Guix does: it leaves guile alone and patches each package directly.

http://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/guile.scm#n405

`guile-dbi` (which I'm working on packaging up for Nix) does the same thing.

http://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/guile.scm#n1112

It seems like it should do this instead. I'll see how many packages require this change and probably do all of them at once.
