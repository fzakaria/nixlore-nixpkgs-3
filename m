From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.cheroot: fixed tests
Date: Thu, 28 Jun 2018 09:05:48 +0000
Message-ID: <42716.c400966218@nixpkgs.nixlore.dev>
In-Reply-To: <42716@nixpkgs.nixlore.dev>
References: <42716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42716#issuecomment-400966218
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh It works, but cherrypy is missing ```backports_functools_lru_cache``` as a checkInput. 
Adding backports_functools_lru_cache to cherrypy works, but it's still failing two tests, I'm looking at it.
Should the changes to cherrypy be in a different PR?

EDIT: Ok, cherrypy failed tests are due to missing requests_toolbelt too. Adding this seems to fix cherrypy.
