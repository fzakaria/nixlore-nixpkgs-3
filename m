From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add python hook to enforce PEP420 namespace
Date: Mon, 16 Mar 2020 22:11:47 +0000
Message-ID: <82756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82756
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Problem**
Some python packages have poorly implemented namespaces (azure-mgmt?, google). It would be nice to have a way to set what namespace should be enforced and delete the corresponding `"namespace/__init__.py"` (PEP420 standard)

**Proposal**
Nix expression:
```
{...}:

buildPythonPackage rec {
  ...
  pythonNamespaces = [ "azure.mgmt" ];
 ..
}
```
corresponding actions (python3):
```
  ..
  rm -f ${python.sitePackages}/"azure/__init__.py"
  rm -f ${python.sitePackages}/"azure/mgmt/__init__.py"
  ..
```

just curious on your thoughts @FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82756
