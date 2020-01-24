From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.fluidasserts: 20.1.28253 -> 20.1.33141
Date: Fri, 24 Jan 2020 04:27:08 +0000
Message-ID: <78401.c577986068@nixpkgs.nixlore.dev>
In-Reply-To: <78401@nixpkgs.nixlore.dev>
References: <78401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78401#issuecomment-577986068
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > is there a way one could add tests that require network connectivity ?
> 
> If the connectivity is local, then yes. If you need the internet, no; that would hinder reproducibility of the builds.
> > what happens if my package depends on OS things like postgresql etc ? can I add them to propagatedBuildInputs ?
> 
> If you need the postgres libraries, that would be a build input. If you want call something like `psql` at runtime, then that would be done with wrapping the executables. If you wanted postgres to be called while just being a "module", then you need to patch the source code so it calls the executable directly.

cool! just found the way to add tests for the mock servers! will do that in another PR though
