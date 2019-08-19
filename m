From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mox3: disabling tests
Date: Mon, 19 Aug 2019 14:57:51 +0000
Message-ID: <66930.c522613906@nixpkgs.nixlore.dev>
In-Reply-To: <66930@nixpkgs.nixlore.dev>
References: <66930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66930#issuecomment-522613906
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The test requirements don't look too weird - could we probably just add them to `checkInputs` and keep running tests?

The problem is the test dependencies are not packaged in nixpkgs, therefore the test is trying to download them from pypi. Sadly this package doesn't have a maintainer and I don't want to put in the effort to package these all just to fix this one test.
