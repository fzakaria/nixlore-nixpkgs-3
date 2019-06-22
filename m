From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "Remove amdadlsdk and amdappsdk."
Date: Sat, 22 Jun 2019 00:20:04 +0000
Message-ID: <63638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63638
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# `git log`

- Revert "Remove amdadlsdk and amdappsdk."

  This reverts commit 08ea7c7ee28a24226c051b467ae0fef0584cfe40.

  This was a part of #61823.

  Firstly, that commit removed those attributes without removing the files
  they refer to, which is strange.

  Secondly, I have a very old but GPGPU-capabale AMD card which doesn't work
  with newer OpenCL infrastructure and hence needs these packages to do GPGPU.

# `nix-instantiate` environment

- Host OS: Linux 4.9, SLNOS 19.09
- Nix: nix-env (Nix) 2.2.2
- Multi-user: yes
- Sandbox: yes
- NIXPKGS_CONFIG:

```nix
{
  checkMeta = true;
  doCheckByDefault = true;
}
```

# `nix-env -qaP` diffs

- On x86_64-linux:
  - New (6):
    - amdadlsdk
    - amdappsdk26
    - amdappsdk27
    - amdappsdk28
    - amdappsdk
    - amdappsdkFull
- On aarch64-linux:
  - New (1):
    - amdadlsdk
- On x86_64-darwin: noop

/cc @ambrop72 @joachifm from that PR

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63638
base-commit: 9983820e9302d0899c6ce6224d2afa4e0854ca28
