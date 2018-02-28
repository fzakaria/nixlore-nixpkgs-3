From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to handle optional dependencies not available on the given (host) platform?
Date: Wed, 28 Feb 2018 15:53:46 +0000
Message-ID: <35906.c369284148@nixpkgs.nixlore.dev>
In-Reply-To: <35906@nixpkgs.nixlore.dev>
References: <35906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35906#issuecomment-369284148
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`assert` and `tryEval`, lolololol.

In seriousness though, this is yet another excellent reason to peak at the `meta` of invalid derivations. Then we can make some adapter for a "best effort" dependency like `pkg: if pkg.meta.available then pkg else null` . Let's bring in @vcunat, @oxij and the other meta check people.
