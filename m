From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wrapPythonProgram: use site.addsitedir instead of PYTHONPATH
Date: Mon, 15 Aug 2016 12:57:28 +0000
Message-ID: <17749.c239795273@nixpkgs.nixlore.dev>
In-Reply-To: <17749@nixpkgs.nixlore.dev>
References: <17749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17749#issuecomment-239795273
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> some programs will break or behave differently just because somewhere in environment there is a PYTHONPATH defined.

Agreed. And therefore we should solve the root of the problem: stop using `PYTHONPATH` in our wrappers to find Python modules.

> we should never allow to extend PYTHONPATH this way 

`PYTHONPATH` is a Python feature. People will want to be able to use it. Using `--set` completely takes away that possibility. 

> but provide a way (eg. via buildEnv) to create custom python environments.

We can add an option to `buildEnv` to modify `PYTHONPATH`, either on a per-application basis, or for the whole environment. We let `buildEnv` set or unset `PYTHONPATH`. 

Edit:

Maybe we should, in general, use wrappers only in environments and not inside derivations that build packages. cc @bennofs
