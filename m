From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wrapPythonProgram: use site.addsitedir instead of PYTHONPATH
Date: Tue, 16 Aug 2016 13:53:19 +0000
Message-ID: <17749.c240108331@nixpkgs.nixlore.dev>
In-Reply-To: <17749@nixpkgs.nixlore.dev>
References: <17749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17749#issuecomment-240108331
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this breaks

```
nix-shell -p pythonPackages.ipython pythonPackages.numpy --run "ipython -c 'import numpy'"
```

because `ipython` won't be able to find `numpy` since the hook adds to `PYTHONPATH`. Testing now.

(Note that I anyway think we should replace this kind of usage with `buildEnv`)
