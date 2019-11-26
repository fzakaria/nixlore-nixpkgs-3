From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why don't apple_sdk frameworks use __propagatedImpureHostDeps?
Date: Tue, 26 Nov 2019 22:45:48 +0000
Message-ID: <67166.c558849974@nixpkgs.nixlore.dev>
In-Reply-To: <67166@nixpkgs.nixlore.dev>
References: <67166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67166#issuecomment-558849974
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like `__propagatedImpureHostDeps` only comes from `propagatedBuildInputs`, but does not come from `buildInputs`. I'm inclined to think that `__propagatedImpureHostDeps` just doesn't fit well into the model here, because there's two different reasons for needing impure host deps:
> 
> 1. The derivation is a binary tool and needs impure host deps to run, and therefore any build step that invokes it needs the impure host deps too.
> 2. The derivation is a library so anything that links to it needs impure host deps.

So should it be enough to just change all the cases of "type 2" to put the frameworks into the `propagatedBuildInputs` instead of `buildInputs`? This would be better than breaking the convention for the meaning of propagated inputs.
