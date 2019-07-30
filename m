From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not add additional cross Systems via overlays
Date: Tue, 30 Jul 2019 22:20:44 +0000
Message-ID: <65589.c516617930@nixpkgs.nixlore.dev>
In-Reply-To: <65589@nixpkgs.nixlore.dev>
References: <65589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65589#issuecomment-516617930
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is sort of intentional? I was always wary for `pkgsCross` because packages shouldn't be ad-hoc depend on concrete platforms' packages, but instead depend on abstract `{build, host, target}^2` package sets.

Concretely, `lib` `pkgsCross` and probably other things aren't dilligently late-bound because it wasn't expecting anyone would need this and all things equal it's good to avoid the additional state.
