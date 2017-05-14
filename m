From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Python: redo setuptools bootstrapping
Date: Sun, 14 May 2017 08:57:53 +0000
Message-ID: <22210.c301299434@nixpkgs.nixlore.dev>
In-Reply-To: <22210@nixpkgs.nixlore.dev>
References: <22210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22210#issuecomment-301299434
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which package is it that has a dependency on setuptools > 30? Our current version is 30.2.0.
This doesn't need much work to get it in a workable state. 

The main issue is whether we want these wheels to be the main versions of our packages. We could instead choose to use these wheels to only bootstrap, and then replace each of these packages with a Nix-built one. That way we can also (more easily) apply certain fixes to the `wheel` package regarding determinism.
