From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jenkins package breaks nix-shell
Date: Wed, 23 Mar 2016 02:04:11 +0000
Message-ID: <14137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14137
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix-shell doesn't work if `jenkins` is in the package list.
```
> nix-shell -p jenkins
bash: source: /nix/store/mycmjb4nzyjwhf7q0n2iix26ywb6xszd-jenkins-1.653: cannot execute binary file
```
Version info:
```
> uname -a
Linux renzo 4.4.4 #1-NixOS SMP Thu Mar 3 23:10:04 UTC 2016 x86_64 GNU/Linux
> nixos-version
16.09pre78286.0bf8a1a (Emu)
> nix-env --version
nix-env (Nix) 1.11.2
> nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09pre78848.9549257"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14137
