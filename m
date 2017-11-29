From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-annex does't work if git is not in the path
Date: Wed, 29 Nov 2017 12:57:14 +0000
Message-ID: <32011.c347852610@nixpkgs.nixlore.dev>
In-Reply-To: <32011@nixpkgs.nixlore.dev>
References: <32011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32011#issuecomment-347852610
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we want it to lookup git from PATH? If so, why?

We have different variants of `git` and there's no one obvious choice that should be hard-coded. So far, the absence of a hard-coded path hasn't been an issue. People who install `git-annex` usually install `git`, too.

> If a Python package depends on `git-annex`, but `git-annex` does a `PATH` lookup to find `git`, then there is no way of packaging a Python *module* that includes a hard reference to `git`.

You could depend on a version of `git-annex` that has a wrapper script to configure `$PATH` in such a case. You could also patch the python module to expose the hard-coded `git` version in `$PATH`.
