From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: patchelf/setup-hook.sh removes runtimeDependencies added by autoPatchelfHook
Date: Thu, 05 Jul 2018 19:15:24 +0000
Message-ID: <43082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43082
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `patchelf` setup hook removes the paths added by `autoPatchelfHook` via the `runtimeDependencies` attribute. One has to also add `dontPatchELF = true;` in order to preserve the RPATH.

It would be nice if `patchelf` had a flag to preserve specific RPATH entries when running `--shrink-rpath`. Failing that, `autoPatchelfHook` should probably disable the `patchelf` hook itself.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43082
