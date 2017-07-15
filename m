From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vcsh: test suite failure
Date: Sat, 15 Jul 2017 04:12:17 +0000
Message-ID: <27134.c315508184@nixpkgs.nixlore.dev>
In-Reply-To: <27134@nixpkgs.nixlore.dev>
References: <27134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27134#issuecomment-315508184
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it's failing again for some reason.

I've looked at the code of both vcsh and Git: vcsh passes flags to `git init` to create a repository with no group permissions, but also passes arguments to `git init` that _require_ the repository to be group readable and group writable. I don't know how this test ever passed! I will have to try bisecting the problem upstream.
