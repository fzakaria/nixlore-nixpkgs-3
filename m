From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Fri, 09 Feb 2018 11:00:39 +0000
Message-ID: <34387.c364403498@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-364403498
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently #34628 is in master now. Good news: The build succeeded. Bad news: the output is apparently too big for hydra.

Do I unserstand this[1] correctly and the size of the sum of all output (docs and binary combined) has to be `<= 2GiB`?

[1] https://github.com/NixOS/hydra/blob/4151be7e69957d22af712dd5410b5ad8aa3a2289/src/hydra-queue-runner/build-remote.cc
