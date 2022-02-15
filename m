From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.ModuleBuild (a dependency of git) fails to cross-compile
Date: Tue, 15 Feb 2022 07:54:37 +0000
Message-ID: <66741.c1039963689@nixpkgs.nixlore.dev>
In-Reply-To: <66741@nixpkgs.nixlore.dev>
References: <66741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66741#issuecomment-1039963689
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_Flips sign_: 0 days since the last incident. NixOS fails to cross compile again.

This time it's https://github.com/NixOS/nixpkgs/pull/157329 depending on _Array-Compare_ which pulls in _Moo_, which lists _ModuleRuntime_ in _propagatedBuildInputs_. As long as there's no structural fix for this issue I'm afraid we risk running into it on every rework of the core perl scripts..

@dasJ If you happen to have some time to look at it again, or someone else who _does_ know perl...
