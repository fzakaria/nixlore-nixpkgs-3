From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pure Python Proposal: add --no-deps to builder and set allow-hosts=None
Date: Thu, 22 Nov 2012 13:49:39 +0000
Message-ID: <185.c10634959@nixpkgs.nixlore.dev>
In-Reply-To: <185@nixpkgs.nixlore.dev>
References: <185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185#issuecomment-10634959
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cillian and me just talked about this and we'd like to take a closer look at the following, before merging this:
- offline distutils: don't we have something in nix, that blocks downloads during buildPhase?
- no-deps probably does not create pth files, which collides with the approach we have in chaoflow/py/pth-create. A second builder (buildPythonPkgWithoutDeps, based on the normal one could be used for packages with circular dependencies. tests in the former would be enabled, in the latter disabled by default)
- before merging to master, it would be great to see a working X with mesa running with these patches (we could use  chaoflow/python for that, which is build by hydra)

@garbas, @peti, anybody else: What do you think?
