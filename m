From: "KentJames" <KentJames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs missing packages on macOS. "matches no derivations"
Date: Sat, 26 Nov 2016 16:46:30 +0000
Message-ID: <20737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20737
X-GitHub-Login: KentJames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Variety of packages not available on macOS. (Can neither see with nix-env -qA, or install with nix-env -i)

### Steps to reproduce

Attempt to install gnu chess and xboard on my OSX(macOS 10.12.1) machine as part of a transition to nix for package management, and trying to mirror my home-brew setup. Despite xboard and gnuchess being available in nixpkgs and easily installed on my other development computer(CentOS 7)

All packages work fine through home-brew, so it is certainly a nixpkgs problem.

Example:

CentOS:
[XXX]>nix-env -qa 'xboard.*'
xboard-4.9.1

macOS:

XXX$ nix-env -qa 'xboard.*'
error: selector ‘xboard.*’ matches no derivations

Therefore install also fails. Other packages are affected like gnuchess. But some other packages like gnugo work just fine, so not too sure what the issue is here.


## Technical details

* System: macOS 10.12.1
* Nix version: 1.11.4
* Nixpkgs version: 17.03pre96205.8f63cc6

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20737
