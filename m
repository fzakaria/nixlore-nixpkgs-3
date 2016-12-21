From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `programs.ssh.forwardX11` vs `services.openssh.forwardX11`
Date: Wed, 21 Dec 2016 12:29:35 +0000
Message-ID: <21332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21332
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've added `programs.ssh.forwardX11` to my config, but rebuild showed a warning:
```
Failed assertions:
- cannot enable X11 forwarding without setting XAuth location
error: unable to build all machine configurations
```
The trick is, `programs.ssh.setXAuthLocation` is already `true`.

At first I thought that module system is broken somewhere, but then I stumbled into `services.openssh.forwardX11` (system builds with it). Is `programs.ssh.forwardX11` deprecated?

### Steps to reproduce

Add `programs.ssh.forwardX11 = true;` to config, observe system doesn't build.

## Technical details

* System: NixOS 16.09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21332
