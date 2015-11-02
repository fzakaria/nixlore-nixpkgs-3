From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Travis build fails more often than it doesn't
Date: Mon, 02 Nov 2015 11:12:38 +0000
Message-ID: <6652.c152990361@nixpkgs.nixlore.dev>
In-Reply-To: <6652@nixpkgs.nixlore.dev>
References: <6652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6652#issuecomment-152990361
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every CI tool we use will have false positives until we provide a heuristic what changes we should build and what changes we want to skip because they're too "big".

There are still improvements that can be made to travis.
- use `nixos-channels` as a base instead of `nixpkgs` repository
- estimate build times using hydra information
- make `curl` quiet
- upload logs to S3 instead of using stdout http://docs.travis-ci.com/user/uploading-artifacts/
- stop all services we don't need to get more memory

Regarding log size we can hardly do anything otherwise we'd lose all debugging output.
