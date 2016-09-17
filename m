From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.buildenv: don't filter non-python packages
Date: Sat, 17 Sep 2016 19:12:13 +0000
Message-ID: <18696.c247798620@nixpkgs.nixlore.dev>
In-Reply-To: <18696@nixpkgs.nixlore.dev>
References: <18696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18696#issuecomment-247798620
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me.

Also, `pythonPath` is marked as deprecated (https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/mk-python-derivation.nix#L27-L28). Maybe we should remove all its occurrences all together and use `propagatedBuildInputs` instead (I was about to begin that shortly, `git grep pythonPath | wc -l` gives me 112 occurences, that could be done in a reasonable amount of time)
