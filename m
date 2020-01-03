From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot connect to Nix store via SSH
Date: Fri, 03 Jan 2020 04:32:58 +0000
Message-ID: <76860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76860
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm following the instructions in: https://nixos.org/nix/manual/#ssec-ssh-substituter. Namely, 
```
nix.sshServe.enable = true;
nix.sshServe.keys = [ "ssh-dss AAAAB3NzaC1k... bob@example.org" ];
```

I've verified that I can successfully do `ssh nix-ssh@hydra.tylerbenster.com`, and this shows the public key authentication when monitored by `journalctl -u sshd -f`on server. However, `nix-env -i hello --substituters ssh://nix-ssh@hydra.tylerbenster.com` fails with:
```
error: cannot connect to 'nix-ssh@hydra.tylerbenster.com'
```
I've added `trustedBinaryCaches` and `binaryCachePublicKeys` in nix.conf on client for what it's worth. I've also tried setting `nix.requireSignedBinaryCaches = false;`, or using `root` instead of `nix-ssh`, but nothing has worked.

It appears that for some reason, `nix-env -i hello --substituters ssh://nix-ssh@hydra.tylerbenster.com` is not using my user's public key, as monitored by `journalctl` on server. As such, I think something may be missing from the manual.

Any ideas what may be wrong?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76860
