From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to customize modules available to virtualenv
Date: Mon, 21 Jan 2013 10:30:34 +0000
Message-ID: <66.c12492061@nixpkgs.nixlore.dev>
In-Reply-To: <66@nixpkgs.nixlore.dev>
References: <66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66#issuecomment-12492061
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aha! I understood virtualenv would somehow preserve a PYTHONPATH setting that was set when creating the virtualenv.

It is also possible to create pth files in the virtualenv's site-packages and point to other site-packages, the recursive pth loader will resolve things correctly.

It might well be that we do not need a virtualenv at all but could work with a simple wrapper for pip. The virtualenv's main purpose is isolation, which with nix is already achieved. We are talking about re-adding things already.
