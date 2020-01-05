From: "angordeyev" <angordeyev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-chrome does not run from the environment that uses libredirect
Date: Sun, 05 Jan 2020 20:10:01 +0000
Message-ID: <76996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76996
X-GitHub-Login: angordeyev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steps to reproduce

```
export LD_PRELOAD='/nix/store/5zmj09p2vnpn6rhkysfci5gjmawwr96n-libredirect-0/lib/libredirect.so' 

google-chrome-stable
````

Some applications like sublimetext can open links in the browser, and some of them use libredirect.
In that case, the links cannot be opened from the application.

[One of the cases described here](https://github.com/NixOS/nixpkgs/issues/73077)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76996
