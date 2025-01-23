From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: run tests in separate derivation
Date: Thu, 23 Jan 2025 09:17:20 +0000
Message-ID: <26400.c2609270814@nixpkgs.nixlore.dev>
In-Reply-To: <26400@nixpkgs.nixlore.dev>
References: <26400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26400#issuecomment-2609270814
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If our CI was capable of completely disallowing changing Python derivations (or derivations in general) in a way that makes their `passthru.tests` fail, I wouldn't mind too much separating the tests to their own derivation, and even then, the tooling would have to be _very_ good in order to compensate for the lack of potential tests failure visibility. Our CI and tooling at the moment is very far away from that, and I think that we should first discuss the ideal CI & tooling state we would like to reach, and implement that, before discussing transitioning an ecosystem-specific tests to a separate derivation.
