From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freetype: include/freetype2 symlink
Date: Tue, 01 Nov 2016 00:19:39 +0000
Message-ID: <20035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20035
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The `freetype2` include directory is a symbolic link to itself.
```
$ ls -ld $(nix-build --no-out-link '<nixpkgs>' -A freetype.dev)/include/freetype2
lrwxr-xr-x  1 acowley  wheel  1 Dec 31  1969 /nix/store/h2rsdjnskxvn1yljpmlgzab10vlkgp85-freetype-2.6.5-dev/include/freetype2 -> .
```
A program I am using ([rospack](http://wiki.ros.org/rospack)) tries to crawl the directory, and ends up emitting warnings including the message, `boost::filesystem::status: Too many levels of symbolic links`.

The program works properly, but I am not sure if this is the intended arrangement of the `freetype2` directory.

* System: darwin
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "17.03pre-git"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20035
