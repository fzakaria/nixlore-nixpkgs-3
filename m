From: "viniciuscr" <viniciuscr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using nix-env -qa on systems without 'less' command returns error
Date: Mon, 15 May 2017 12:28:27 +0000
Message-ID: <25799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25799
X-GitHub-Login: viniciuscr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
On systems that does not have the `less` command installed by default the `nix-env -qa program` returns error: 
> sh: /usr/bin/less: not found

Even after installing less using nix it still returning the same error

### Steps to reproduce
In any OS without less installed execute `nix-env -qa python` 


## Technical details
I belieave the problem is that the call for less command is hardcoded to the path  /usr/bin/less
It should be able to use the less command installed by nix.

* System: ChromeOS  58.0.3029.89 (64-bit)
* Nix version: nix-env (Nix) 1.11.7
* Nixpkgs version: "17.09pre104029.fff8cc7"
* Sandboxing enabled: didn't work

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25799
