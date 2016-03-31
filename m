From: "philip-wernersbach" <philip-wernersbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing OpenJDK pulls in X11 libraries even on servers
Date: Thu, 31 Mar 2016 15:54:24 +0000
Message-ID: <14345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14345
X-GitHub-Login: philip-wernersbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info
- Kernel: N/A
- System: NixOS (Any Version)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre79463.d88ae10
## Describe your issue here

Installing OpenJDK on NixOS pulls in X11 libraries even when the system is a GUI-less server. This results in unnecessary dependencies, as any package that depends on a JDK will cause OpenJDK to be installed, which will in turn cause the X11 libraries to be pulled in, which will in turn cause the dependencies of the X11 libraries to be pulled in and so on and so forth.

The unnecessary dependencies are installed regardless of if the program that depends on the JDK uses the Java GUI libraries.
### Expected result

X11 libraries and their dependencies are only installed if the system has GUI functionality enabled.
### Actual result

X11 libraries and their dependencies are always installed.
### Steps to reproduce

Install any package on NixOS that depends on a JDK.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14345
