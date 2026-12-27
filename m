From: "Hier0nim" <Hier0nim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lenovo-legion: fix Python metadata check by matching pname to legion_linux
Date: Sun, 27 Dec 2026 21:09:04 +0000
Message-ID: <608220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608220
X-GitHub-Login: Hier0nim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```text
lenovo-legion-app> Running phase: pythonMetadataCheckPhase
lenovo-legion-app> Executing pythonMetadataCheckPhase
lenovo-legion-app> No package metadata was found for lenovo-legion-app
```

https://github.com/johnfanv2/LenovoLegionLinux/blob/468d63e62e6fdb37286a9ff9fd139bb236029d7a/python/legion_linux/setup.cfg#L1-L3

https://github.com/NixOS/nixpkgs/commit/657d4d59f36369f8ffb9ee95b44796e5033bed97

```text
legion-linux> Running phase: pythonMetadataCheckPhase
legion-linux> Executing pythonMetadataCheckPhase
legion-linux> Running phase: postPatchMkspecs
```

## Things done

- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).
- Built on platform:
  - [x] x86_64-linux (`cdaea047fcab9e534ffff5011e32872ec500665d`, `lenovo-legion.overrideAttrs { pname = "legion-linux"; }`)
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR.

Assisted-by: OpenCode (OpenAI GPT-6.3 Astra)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608220
base-commit: 646d309299b7d5964498e2677e33f76d6d6acc9f
