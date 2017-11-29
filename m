From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-annex does't work if git is not in the path
Date: Wed, 29 Nov 2017 12:02:36 +0000
Message-ID: <32011.c347840220@nixpkgs.nixlore.dev>
In-Reply-To: <32011@nixpkgs.nixlore.dev>
References: <32011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32011#issuecomment-347840220
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is expected behavior.

Do we want it to lookup `git` from `PATH`? If so, why? Why not patch it to point directly to `git`? The reason I am asking is because of #32167. If a Python package depends on `git-annex`, but `git-annex` does a `PATH` lookup to find `git`, then there is no way of packaging a Python *module* that includes a hard reference to `git`.
