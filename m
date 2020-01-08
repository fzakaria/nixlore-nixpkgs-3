From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.7 pycurl build failing in latest unstable
Date: Wed, 08 Jan 2020 10:50:04 +0000
Message-ID: <77304.c571995369@nixpkgs.nixlore.dev>
In-Reply-To: <77304@nixpkgs.nixlore.dev>
References: <77304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77304#issuecomment-571995369
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building the same derivation three times, having 2 failures and 1 successful build. The failures are different from the one in the given build log.

Command: `nix-build --check -A python37Packages.pycurl --show-trace` on latest `master`
Success logs: https://gist.github.com/307c2014934bcc0f7a18bbb659737e3d
Failure logs: https://gist.github.com/757aa7adc164de126c87ade80894b899

I think that `pycurl` tests are a bit... "flaky", so to say. (read "non-deterministic")
