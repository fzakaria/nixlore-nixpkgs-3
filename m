From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hdajackretask (from alsaTools) segfaults
Date: Sat, 06 May 2017 15:40:34 +0000
Message-ID: <25558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25558
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Trying to re-assign the sound card jack connection functions, I encountered this.
The hdajackretask tool from the alsaUtils package segfaults.

It has also been mentioned here: #13213

### Steps to reproduce
running
`nix-shell -p alsaTools --run hdajackretask`
gives:

```
/tmp/nix-shell.exZPFD/rc: line 1: 17086 Segmentation fault      hdajackretask
```


## Technical details

* System: 17.03.1098.a162c6c828 (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: 17.03.1098.a162c6c828
* Sandboxing enabled: true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25558
