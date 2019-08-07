From: "Stanislav-Lapata" <Stanislav-Lapata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wasm-pack-0.8.1 broken on darwin
Date: Wed, 07 Aug 2019 21:01:09 +0000
Message-ID: <66298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66298
X-GitHub-Login: Stanislav-Lapata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`ld: library not found for -lcurl`
`ld: framework not found Security`

**To Reproduce**
Steps to reproduce the behavior:
1. nix-env -i wasm-pack

**Expected behavior**
Should install wasm-pack

**Additional context**
After add `curl` and `darwin.apple_sdk.frameworks.Security` to buildInputs works well

**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixpkgs-19.09pre184777.df738814d1b"`
 - channels(stanislavlapata): `"unstable-19.09pre187222.002b853782e, darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66298
