From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hydra-init fails because `root` postgresql user no longer exists
Date: Tue, 11 Jul 2017 21:42:03 +0000
Message-ID: <27314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27314
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
● hydra-init.service
   Loaded: loaded (/nix/store/9v9bnxxcxlmzfhsim1ac4qbd5kkkvgbl-unit-hydra-init.service/hydra-init.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Tue 2017-07-11 23:32:33 CEST; 21ms ago
  Process: 12543 ExecStartPre=/nix/store/kqsyg3nbq2x80zs6wmpfp7gz8gz16a6v-unit-script/bin/hydra-init-pre-start (code=exited, status=1/FAILURE)
      CPU: 16ms

Jul 11 23:32:33 c-cube systemd[1]: Starting hydra-init.service...
Jul 11 23:32:33 c-cube hydra-init-pre-start[12543]: createuser: could not connect to database postgres: FATAL:  role "root" does not exist
Jul 11 23:32:33 c-cube systemd[1]: hydra-init.service: Control process exited, code=exited status=1
Jul 11 23:32:33 c-cube systemd[1]: Failed to start hydra-init.service.
Jul 11 23:32:33 c-cube systemd[1]: hydra-init.service: Unit entered failed state.
Jul 11 23:32:33 c-cube systemd[1]: hydra-init.service: Failed with result 'exit-code'.
```

### Steps to reproduce

Enable the hydra module on NixOS >= 17.09.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27314
