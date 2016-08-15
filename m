From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wrapPythonProgram: use site.addsitedir instead of PYTHONPATH
Date: Mon, 15 Aug 2016 10:07:27 +0000
Message-ID: <17749.c239769610@nixpkgs.nixlore.dev>
In-Reply-To: <17749@nixpkgs.nixlore.dev>
References: <17749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17749#issuecomment-239769610
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Therefore I think we shouldn't set/prefix `PYTHONPATH` at all, and use `buildEnv` with  `--set PYTHONHOME`. It requires a lot of work though; a solution would have to be found for the `checkPhase`  and all the code outside `python-packages.nix` that sets `PYTHONPATH` would have to use `python.buildEnv`.

Anyway, until then I think I am fine with this change as I don't add anything to `PYTHONPATH`.
