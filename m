From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Jupyterlab 0.31.12
Date: Mon, 09 Apr 2018 14:25:52 +0000
Message-ID: <38566.c379770742@nixpkgs.nixlore.dev>
In-Reply-To: <38566@nixpkgs.nixlore.dev>
References: <38566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38566#issuecomment-379770742
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl thanks for the wrapper. I didn't add nodejs because it breaks the build in sandbox mode:
```
setting SOURCE_DATE_EPOCH to timestamp 1520372440 of file jupyterlab-0.31.12/PKG-INFO
patching sources
configuring
building
running bdist_wheel
running jsdeps
Installing build dependencies with npm.  This may take a while...
> node /build/jupyterlab-0.31.12/jupyterlab/staging/yarn.js install
yarn install v1.3.2
warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
warning Skipping preferred cache folder "/homeless-shelter/.cache/yarn" because it is not writable.
warning Selected the next writable cache folder in the list, will be "/build/.yarn-cache-1000".
```
