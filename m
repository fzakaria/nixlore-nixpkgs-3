From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wrapPythonProgram: use site.addsitedir instead of PYTHONPATH
Date: Mon, 15 Aug 2016 09:59:22 +0000
Message-ID: <17749.c239768270@nixpkgs.nixlore.dev>
In-Reply-To: <17749@nixpkgs.nixlore.dev>
References: <17749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17749#issuecomment-239768270
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I think the problem is somewhat different. The problem that is described there IIUC is that when you put a derivation into `propagatedBuildInputs`, you get not only its binaries but also its Python modules in your `PYTHONPATH`. `buildEnv` works nicely to isolate that. This one is messier -- inside any Python executable `PYTHONPATH` is set to its dependencies closure, and when it tries to `exec` another Python executable, the other one prefixes its `PYTHONPATH` to the first one, and hilarity ensues.
