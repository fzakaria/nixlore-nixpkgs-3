From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make it easy for nix-copy-closure copy all contents of /nix/store
Date: Fri, 01 Mar 2019 12:22:36 +0000
Message-ID: <56574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56574
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently in order to copy all contents of my `/nix/store` to another machine I have to do a clumsy:
```
find /nix/store/ -mindepth 1 -maxdepth 1 -not -name '.links' | \
  xargs nix-copy-closure --to user@host.example.org
```
Something like a special `--all` or positional `all` argument to copy all contents of the store would make things much simpler. I'm just guessing but this is probably the main use case of `nix-copy-closure`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56574
