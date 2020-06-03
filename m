From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why don't apple_sdk frameworks use __propagatedImpureHostDeps?
Date: Wed, 03 Jun 2020 07:04:31 +0000
Message-ID: <67166.c638000931@nixpkgs.nixlore.dev>
In-Reply-To: <67166@nixpkgs.nixlore.dev>
References: <67166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67166#issuecomment-638000931
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not sure what you mean, remove what all?

> I don't think propagating inputs implicitly is a good idea, especially for impurities like this.

This isn’t propagating the full input, it’s propagating *just* the impurity. And the reason is because the sandbox doesn’t care about whether dependencies are direct or indirect, it only cares that they’re accessed somehow, so without punching a large hole in the sandbox (like we just did for Nix 2.3.5) we need a way to tell the sandbox “/System/Library/Frameworks/CoreFoundation.framework needs to be accessible at runtime if `darwin.apple_sdk.frameworks.CoreFoundation` exists anywhere in the dependency tree”, and that seems to be precisely what `__propagatedImpureHostDeps` does.
