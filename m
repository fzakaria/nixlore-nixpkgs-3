From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package tests
Date: Sun, 10 Nov 2019 08:22:51 +0000
Message-ID: <27604.c552173623@nixpkgs.nixlore.dev>
In-Reply-To: <27604@nixpkgs.nixlore.dev>
References: <27604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27604#issuecomment-552173623
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we end up having an untested set like we have `pkgsi686Linux`, but yeah, not having it as a default might be a good idea.

I do not think that including the tests in the main build itself leads to a good balance of incentives, so I guess putting them into `passthru.tests` for now is an OK idea.

(I guess in the long run we could teach `mkDerivation` that sequentialisation trick by @Profpatsch and give it a list of functions from untested outputs to installed tests)
