From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.linux.override { extraConfig = ... } stopped working?
Date: Thu, 25 Aug 2016 13:41:53 +0000
Message-ID: <17989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17989
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On NixOS 16.03 I use this override to customize the kernel config:

```
  nixpkgs.config = {
    packageOverrides = pkgs: {
      linux_4_4 = pkgs.linux_4_4.override {
        # Add Ubuntu CIFS configuration
        extraConfig = ''
          CIFS_STATS y
          CIFS_WEAK_PW_HASH y
          CIFS_UPCALL y
          CIFS_XATTR y
          CIFS_POSIX y
          CIFS_ACL y
          CIFS_DEBUG y
          CIFS_DFS_UPCALL y
          CIFS_SMB2 y
          CIFS_SMB311 y
          CIFS_FSCACHE y
        '';
      };
    };
  };
```

But on NixOS unstable (git master) that config is not applied. Both master and stable use the linux 4.4 kernel, so I think I'm modifying the right attribute. But somethings wrong. What? Where?

(Btw, is there a way to customize the _current_ kernel? I don't like that I'm using version specific attribute above.)
### Steps to reproduce

Build NixOS on release-16.03 and master with customized kernel config. Notice that the customization isn't applied on master.
## Technical details
- System: NixOS
- Nix version: 1.11.2
- Nixpkgs version: 6bfe45935541c20032bcaab910dc1a69087adfbf (master branch today)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17989
