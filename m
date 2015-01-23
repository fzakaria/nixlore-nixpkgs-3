From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell-ng: extend generic-builder to export shell-hook and $configureFlags
Date: Fri, 23 Jan 2015 12:22:26 +0000
Message-ID: <5916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5916
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provide a `shellHook` in normal builds that runs our non-standard setup phases:

```
runHook setupCompilerEnvironmentPhase && runHook jailbreakPhase && runHook compileBuildDriverPhase
```

We also might want to re-consider use of `local` in these hooks, which prevents them from being run via `eval`.

Furthermore, the interactive `env` environment should define meaningful `$configureFlags` that users can pass to `./Setup configure` to configure the build the same way we to in Nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5916
