From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: man pages no longer available
Date: Wed, 11 May 2016 19:47:42 +0000
Message-ID: <15392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15392
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As of latest unstable, man pages for c functions no longer works.
### Steps to reproduce

In `/etc/nixos/configuration.nix`:

```
  environment.systemPackages = with pkgs; [
    ...
    manpages
    ...
  ];
```

```
andy@xps:~$ man memcpy
No manual entry for memcpy
```
## Technical details
- System: 16.09pre82105.7465bcd (Flounder)
- Nix version: nix-env (Nix) 1.11.2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15392
