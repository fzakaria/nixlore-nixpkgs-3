From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python: How to make result of overridePythonAttrs overridable?
Date: Sat, 02 Dec 2017 19:54:45 +0000
Message-ID: <32263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32263
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The currently recommended way of overriding Python packages seem to be using ``overridePythonAttrs`` function of ``buildPythonPackage``. Unfortunately, ``overridePythonAttrs`` does not seem to be overridable by itself. If I manage to chain multiple ``overridePythonAttrs`` (e.g. with fixed-points overlays) I get ``attribute 'overridePythonAttrs' missing``.

Yet, ``overrideDerivation`` was overridable.

Am I missing something? Would it be hard to make ``overridePythonAttrs`` overridable?

### Steps to reproduce

Works

    with import <nixpkgs> {};

    (pythonPackages.pillow.overrideDerivation(old: {
      name = "pillow-override";
    })).overrideDerivation(old: {
    })

Does not

    with import <nixpkgs> {};

    (pythonPackages.pillow.overridePythonAttrs(old: {
      name = "pillow-override";
    })).overridePythonAttrs(old: {
    })

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32263
