From: "cust0dian-old" <cust0dian-old@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.glances: fix darwin build
Date: Fri, 24 Jan 2020 10:25:24 +0000
Message-ID: <78404.c578073336@nixpkgs.nixlore.dev>
In-Reply-To: <78404@nixpkgs.nixlore.dev>
References: <78404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78404#issuecomment-578073336
X-GitHub-Login: cust0dian-old
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that build fails on Python 3.7 and 3.8 due to missing `psutil`(?):

```
builder for '/nix/store/s5fm7dj32ja43gvizw2qrkv5mxilsk2p-python3.8-glances-3.1.3.drv' failed with exit code 1; last 10 log lines:
  running install tests
  no Makefile or custom buildPhase, doing nothing
  pythonCatchConflictsPhase
  pythonRemoveBinBytecodePhase
  pythonImportsCheckPhase
  Executing pythonImportsCheckPhase
  setuptoolsCheckPhase
  Executing setuptoolsCheckPhase
  running test
  psutil library not found. Glances cannot start.
builder for '/nix/store/k7hi80d9c5gg2vlixiv1qgl5g285fgh9-python3.7-glances-3.1.3.drv' failed with exit code 1; last 10 log lines:
  running install tests
  no Makefile or custom buildPhase, doing nothing
  pythonCatchConflictsPhase
  pythonRemoveBinBytecodePhase
  pythonImportsCheckPhase
  Executing pythonImportsCheckPhase
  setuptoolsCheckPhase
  Executing setuptoolsCheckPhase
  running test
  psutil library not found. Glances cannot start.
```

but I'm not sure if it's related to my changes? I can debug this further if it's an issue.
