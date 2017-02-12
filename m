From: "tari" <tari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] flexget: 1.2.337 -> 2.8.17
Date: Sun, 12 Feb 2017 08:16:52 +0000
Message-ID: <21636.c279203686@nixpkgs.nixlore.dev>
In-Reply-To: <21636@nixpkgs.nixlore.dev>
References: <21636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21636#issuecomment-279203686
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it; I misunderstood the docs as to the extent of the effect of sandboxing.

It's a little difficult to tell with the unrelated zope build failures, but I think I've made everything work correctly that is expected to, with the exception of python35Packages.zerobin which fails running tests.

That appears to be a bug in how zerobin is packaged though, since the source distribution appears to include a copy of cherrypy that does not get installed, but is picked up when running tests and in turn tries to import modules from the version of cherrypy provided by Nix (which is not the same version).

Meanwhile, zerobin itself doesn't appear to have any actual tests so I added a commit that disables tests for it since that wasn't doing anything useful.
