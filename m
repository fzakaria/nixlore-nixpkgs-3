From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openmpi: 1.10.7->3.0.0, add markuskowa as maintainer
Date: Sun, 11 Feb 2018 06:38:17 +0000
Message-ID: <34065.c364727016@nixpkgs.nixlore.dev>
In-Reply-To: <34065@nixpkgs.nixlore.dev>
References: <34065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34065#issuecomment-364727016
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks the for input. I could identify the problem: one particular test in mpi4py (test_spawn.py) fails, when built  in a sandboxed environment. This failure is caused by openmpi not being able to communicate with its processes resulting in a hanging build process (this is what caused the hydra eval to time out). This test is only executed for openmpi version 3.0.0 or greater even though the spawn feature is already available in all previous stable openmpi versions. I added a patch that turns off this specific test. This might not be best practice but it solves the problem for now. Since all unit tests still run with sandbox disabled the package could still be considered functional (?).
