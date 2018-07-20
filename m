From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Feature/ghc gmp
Date: Fri, 20 Jul 2018 20:39:33 +0000
Message-ID: <43711.c406720561@nixpkgs.nixlore.dev>
In-Reply-To: <43711@nixpkgs.nixlore.dev>
References: <43711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43711#issuecomment-406720561
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Err the point of this is the GMP ones, not the integer simple ones. GMP was just being inferred by default before, and that inferred (on the GHC side) happened to be unreliable (in the cross case). This forces the build system to use GMP when we want it to. By contrast, I'm not sure why anything has changed for the integer-simple builds, unless those happen to depend on the GMP ones for some reason and thus are downstream rebuilds.
