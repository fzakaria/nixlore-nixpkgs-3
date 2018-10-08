From: "mikesperber" <mikesperber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wxmac fails to build due to missing CF functions
Date: Mon, 08 Oct 2018 18:28:19 +0000
Message-ID: <48065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48065
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The current wxmac port fails to build.

### Steps to reproduce

Build wxmac from latest git.

```
Undefined symbols for architecture x86_64:
  "_CFURLCreateFromFSRef", referenced from:
      wxMacFSRefToPath(FSRef const*, __CFString const*) in basedll_filefn.o
  "_CFURLGetFSRef", referenced from:
      wxMacPathToFSRef(wxString const&, FSRef*) in basedll_filefn.o
```

## Technical details

wxWidgets uses some deprecated CoreFoundation functions, which are no longer there.

Upstream version 3.0.4 still uses these functions.

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.0.0, macOS 10.14`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.2`
 - channels(sperber): `"nixpkgs-16.03pre70724.d4bebcb"`
 - nixpkgs: `/afs/deinprogramm.de/home/sperber/build/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48065
