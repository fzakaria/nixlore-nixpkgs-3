From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jupyter Notebook has no kernels with Python 2
Date: Mon, 13 Mar 2017 18:57:27 +0000
Message-ID: <23855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23855
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Ditto.

### Steps to reproduce

1. Build `python2.buildEnv.override { extraLibs = with python2.pkgs; [ notebook ]; }`; (you'll need `ignoreCollisions`; maybe that's the problem but it doesn't seem so);
2. Run `jupyter-notebook`;
3. Try to create new notebook; see that there are no kernels available.

## Technical details

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) c05ac3ea126300ee65345bd0b07ab212aa9b5f6a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23855
