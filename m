From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dynamic config options don't work as expected
Date: Wed, 25 May 2016 16:05:38 +0000
Message-ID: <15699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15699
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have this error when defining bind mounts for containers:

```
building Nix...
building the system configuration...
error: dynamic attribute ‘"/test"’ at /etc/nixos/configuration.nix:82:5 already defined at /etc/nixos/configuration.nix:81:5
```
### Steps to reproduce

First container builds ok, but second results into error.

```
  containers.test_works = {
    bindMounts."/test".hostPath = "/tmp";
    bindMounts."/test".isReadOnly = false;
    config = {};
  };

  containers.test_doesnt = {
    bindMounts."/${"test"}".hostPath = "/tmp";
    bindMounts."/${"test"}".isReadOnly = false;
    config = {};
  };
```

But this one builds:

```
  containers.test_wrks2 = {
    bindMounts."/${"test"}" = {
      hostPath = "/tmp";
      isReadOnly = false;
    };
    config = {};
  };
```
## Technical details
- System: 16.03.858.b8d7324 (Emu) 
- Nix version: (Nix) 1.11.2
- Nixpkgs version: "16.03.858.b8d7324

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15699
