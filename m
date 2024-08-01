From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: run tests in separate derivation
Date: Thu, 01 Aug 2024 09:10:17 +0000
Message-ID: <26400.c2262514043@nixpkgs.nixlore.dev>
In-Reply-To: <26400@nixpkgs.nixlore.dev>
References: <26400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26400#issuecomment-2262514043
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should (by default) add such a `tested` attribute, or put the tests in a `passthru.tests` derivation. In fact, I think that building the tests in the same derivation has the advantage that it forces us to observe the failure, which in turn can warn us about failures also in dependent packages. The same reasoning also pushes me to advocate in transitioning from adding a `passthru.tests.version` to `versionCheckHook`. See also:

- https://nixos.org/manual/nixpkgs/unstable/#tester-testVersion
- https://github.com/NixOS/nixpkgs/pull/320266
- And the discussion that began here: https://discourse.nixos.org/t/improve-the-jdk-infrastructure-on-nixpkgs/45678/14?u=doronbehar .
