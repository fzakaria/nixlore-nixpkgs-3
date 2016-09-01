From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: some packages don't propagate `python` causing "nix-shell -p" to fail
Date: Thu, 01 Sep 2016 15:25:05 +0000
Message-ID: <17679.c244115089@nixpkgs.nixlore.dev>
In-Reply-To: <17679@nixpkgs.nixlore.dev>
References: <17679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17679#issuecomment-244115089
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is bad about `propagatedBuildInputs`? I wouldn't be surprised if I misunderstand them. Typically I read these as "these are run-time dependencies". 

We could do without propagating `python`. Python applications would still function since their shebangs have been patched. However, wouldn't you then get another inconsistency, when using `nix-shell -p pythonPackages.foo` where `foo` is a package without any items in `/bin` and a `pythonPackages.bar` where `bar` is a package that does have `/bin`? The latter would then have `python` on its path, right?
