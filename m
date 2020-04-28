From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc - statically linked closure-size
Date: Tue, 28 Apr 2020 19:58:47 +0000
Message-ID: <34376.c620822820@nixpkgs.nixlore.dev>
In-Reply-To: <34376@nixpkgs.nixlore.dev>
References: <34376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34376#issuecomment-620822820
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I patched out the indirect dependency on GHC here: https://github.com/NixOS/nixpkgs/pull/86194. The runtime closure is down to 180MB.

Still, every `haskellPackages` library has a runtime dependency on the GHC closure, because the base packages are not split, which is a different issue.
And of course we should still catch cabal to not generate the `datadir`/… symbols if we pass a flag, which we should make the default for `haskellPackages` (unless a package really needs it, then it can enable it manually).
