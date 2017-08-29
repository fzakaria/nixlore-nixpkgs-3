From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.withPackages: ignore collisions
Date: Tue, 29 Aug 2017 10:52:47 +0000
Message-ID: <28666.c325627997@nixpkgs.nixlore.dev>
In-Reply-To: <28666@nixpkgs.nixlore.dev>
References: <28666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28666#issuecomment-325627997
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this case `pylint` bundles a `bin/pytest` in its release tarball.

So the desired workflow is to use `python.withPackage` first, then switch to `python.buildEnv.override` as needed?

I think it's a little strange, given that I have never needed to give a second thought about installing multiple Python packages in one environment (Pip doesn't complain about installing pylint and pytest together).

Anyway, `python.buildEnv.override` works for me.
