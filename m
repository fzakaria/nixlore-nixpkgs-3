From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rsync: enable iconv
Date: Sun, 25 Jun 2017 23:35:17 +0000
Message-ID: <26864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26864
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Please build rsync with iconv support. It is important to sync files from Mac to Linux with correct UTF-8 filenames.

- https://askubuntu.com/questions/533690/rsync-with-special-character-files-not-working-between-mac-and-linux/540960
- http://www.open-source-blog.de/2011/01/05/rsync-zwischen-macos-hfs-und-linux-ext3-und-defekte-dateinamen/ (german)

```
[nix-shell:~]$ rsync --version
rsync  version 3.1.2  protocol version 31
Capabilities: ... no iconv ...
```

cc @peti @kampfschlaefer 

### Steps to reproduce

```
nix-shell -p rsync
[nix-shell:~]$ rsync -ahz --del --iconv=UTF8-MAC,UTF-8  --exclude '_davidak' /Volumes/Drobo/ root@nas.lan:/data/media/
rsync: --iconv=UTF8-MAC,UTF-8: unknown option
rsync error: syntax or usage error (code 1) at main.c(1567) [client=3.1.2]
```

## Technical details

* System: OS X 10.10.5
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: "17.09pre109589.afd2bdbad2"
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26864
