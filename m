From: "SquircleSpace" <SquircleSpace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lisp-modules generation broke/flaky?
Date: Thu, 22 Feb 2018 02:12:28 +0000
Message-ID: <32344.c367544115@nixpkgs.nixlore.dev>
In-Reply-To: <32344@nixpkgs.nixlore.dev>
References: <32344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32344#issuecomment-367544115
X-GitHub-Login: SquircleSpace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, looks like 4db842f465f06f16a64eb2651cd863b5b44b2b74 broke the thing I'm expecting to work.  Prior to that commit, I can put a lisp package in a derivation's buildInputs and then my builder can use ASDF to find the lisp systems provided by the package.  After that commit, ASDF barfs about not being able to locate the system.

This is a separate issue, but it is preventing me from testing my new version of quicklisp-to-nix.
