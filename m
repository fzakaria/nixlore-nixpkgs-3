From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.tlslite-ng: init at 0.7.5, migrate tlslite references to it, delete tlslite
Date: Mon, 10 Dec 2018 12:33:08 +0000
Message-ID: <51664.c445799966@nixpkgs.nixlore.dev>
In-Reply-To: <51664@nixpkgs.nixlore.dev>
References: <51664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51664#issuecomment-445799966
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the normal way to do this is to delete the package and then add an alias to `throw “foo has been removed because bar. use baz instead”`.

I’d prefer that we don’t just alias this to the ng version, because then it’s not clear what libraries a derivation is actually using.
