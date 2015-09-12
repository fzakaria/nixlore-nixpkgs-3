From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package build fails: too many directories
Date: Sat, 12 Sep 2015 02:03:02 +0000
Message-ID: <9707.c139702071@nixpkgs.nixlore.dev>
In-Reply-To: <9707@nixpkgs.nixlore.dev>
References: <9707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9707#issuecomment-139702071
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, you can skip the configure test that triggers the bug:

export gl_cv_func_getcwd_abort_bug="no"

I've hacked this into preHook in pkgs/stdenv/darwin/default.nix in my local tree.
