From: "JeffLabonte" <JeffLabonte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.jupyterlab_server: 1.0.7 -> 1.1.0
Date: Tue, 07 Apr 2020 02:49:12 +0000
Message-ID: <84533.r388749391@nixpkgs.nixlore.dev>
In-Reply-To: <84533@nixpkgs.nixlore.dev>
References: <84533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84533#pullrequestreview-388749391
X-GitHub-Login: JeffLabonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It doesn't build:

```
jflabonte/.cache/nixpkgs-review/pr-84533/build.nix
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
builder for '/nix/store/2f86ljv5g3xv2wrkjg5iqiw6dm29hh90-python3.7-jupyterlab-2.0.1.drv' failed with exit code 1; last 10 log lines:
  adding 'jupyterlab-2.0.1.dist-info/top_level.txt'
  adding 'jupyterlab-2.0.1.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/jupyterlab-2.0.1/dist /build/jupyterlab-2.0.1
  Processing ./jupyterlab-2.0.1-py3-none-any.whl
  ERROR: Could not find a version that satisfies the requirement jupyterlab-server~=1.0.0 (from jupyterlab==2.0.1) (from versions: none)
  ERROR: No matching distribution found for jupyterlab-server~=1.0.0 (from jupyterlab==2.0.1)
builder for '/nix/store/m9zbkkkwvq1vlrmbv2i91inf6xc9jbvv-python3.8-jupyterlab-2.0.1.drv' failed with exit code 1; last 10 log lines:
  adding 'jupyterlab-2.0.1.dist-info/top_level.txt'
  adding 'jupyterlab-2.0.1.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/jupyterlab-2.0.1/dist /build/jupyterlab-2.0.1
  Processing ./jupyterlab-2.0.1-py3-none-any.whl
  ERROR: Could not find a version that satisfies the requirement jupyterlab-server~=1.0.0 (from jupyterlab==2.0.1) (from versions: none)
  ERROR: No matching distribution found for jupyterlab-server~=1.0.0 (from jupyterlab==2.0.1)
cannot build derivation '/nix/store/fyygvli87nbsqf47bxjw70a2xp8x69mw-env.drv': 2 dependencies couldn't be built
[4 built (2 failed), 164 copied (306.4 MiB), 53.7 MiB DL]
error: build of '/nix/store/fyygvli87nbsqf47bxjw70a2xp8x69mw-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/84533
2 package failed to build:
python37Packages.jupyterlab python38Packages.jupyterlab

2 package built:
python37Packages.jupyterlab_server python38Packages.jupyterlab_server
```
