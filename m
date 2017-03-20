From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: wrapPythonPrograms should not add (propagated) build inputs to wrappers
Date: Mon, 20 Mar 2017 15:22:12 +0000
Message-ID: <24128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24128
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This causes undesired runtime dependencies. For example, `system-config-printer` has a runtime dependency on `curl.dev`, because `pycurl` has `curl` as a propagated build input:
```
$ nix-build -A system-config-printer
/nix/store/m327x6b9indnxr9a1jmp6rzx9qjiccmq-system-config-printer-1.5.7

$ nix-store -q --references ./result | grep dev
/nix/store/915rpb4ikll4nbl5y7kihdg7c445jzgb-curl-7.53.1-dev
```

In general, wrapper generators should not arbitrarily inject all build-time dependencies into the wrapper script.

## Technical details

* Nixpkgs version: NixOS 17.09 acb79583e246d061657c020a67a4babfbeb3298d

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24128
