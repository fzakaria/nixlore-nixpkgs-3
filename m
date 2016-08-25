From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "Print Test Page" in GNOME results in error
Date: Thu, 25 Aug 2016 14:10:44 +0000
Message-ID: <17990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17990
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Setting up a printer in GNOME and pressing "Print Test Page" (in system-config-printer) results in this error dialog:

```
CUPS server error
There was an error during the CUPS operation: 'No such file or directory'.
```

AFAIK, this is not a regression, it has simply never worked.
### Steps to reproduce

```
$ nix-build -A system-config-printer
$ ./result/bin/system-config-printer
... add printer
... select "Print Test Page"
... watch the error message appear and no print being done
```
## Technical details
- System: NixOS 16.09.git.6bfe459 (Flounder) (latest master as of today)
- Nix version: 1.11.2
- Nixpkgs version: b71d71c576df3dbac8af76241260246010e08536  (latest master as of today)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17990
