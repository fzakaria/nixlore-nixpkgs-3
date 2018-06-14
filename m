From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc - statically linked closure-size
Date: Thu, 14 Jun 2018 13:19:40 +0000
Message-ID: <34376.c397293297@nixpkgs.nixlore.dev>
In-Reply-To: <34376@nixpkgs.nixlore.dev>
References: <34376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34376#issuecomment-397293297
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MartinPotier there’s two solutions, one for this specific use case and one general.

* This specific use case: Look at the output of `why-depends` and patch out all references to the `Paths_` modules in the respective transitive dependencies
* General: Patch Cabal so that you can give Cabal a list of symbols it should put into the generated `Paths_` module.
