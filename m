From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hydra: initial config fails
Date: Fri, 28 Jul 2017 15:59:07 +0000
Message-ID: <27718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27718
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Just now I tried to run Hydra on my workstation. 

### Steps to reproduce

```
  services.postgresql.enable = true;
  services.hydra = {
    enable = true;
    minimumDiskFree = 10;
    minimumDiskFreeEvaluator = 10;
    useSubstitutes = true;
    hydraURL = "foo";
    notificationSender = "foo@foo.foo";
  };

```

and got
```
hydra-init-pre-start[27278]: createuser: could not connect to database postgres: FATAL:  role "root" does not exist
```




## Technical details

NixOS master at a7c8f5e419ba07711c132bf81baaab0e74862cce.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27718
