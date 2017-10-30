From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: okular: Unable to open (Drawing|Annotating)Tools XML when being run via nix-shell
Date: Mon, 30 Oct 2017 16:33:28 +0000
Message-ID: <30977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30977
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When starting Okular via `nix-shell` (without okular installed in the environment), it prints above two error messages, and annotation features don't work.

strace tells me it is searching for `drawingtools.xml` and `tools.xml` in the following directories and order:
```
$USER/.local/share/okular/
/run/opengl-driver/share/okular/
/etc/per-user-pkgs/$USER/share/okular/
$USER/.nix-profile/share/okular/
/nix/var/nix/profiles/default/share/okular/
/run/current-system/sw/share/okular/
```

### Steps to reproduce
```nix-shell -p okular --run okular```
On a system without `okular` being currently installed.

## Technical details

* System: NixOS 18.03.git.5c35db3 (Impala)
* Nix version: 1.11.15
* Nixpkgs version: 5c35db3e9b1e365dc92414b1b926d8dfec684217
* Sandboxing enabled: true

/cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30977
