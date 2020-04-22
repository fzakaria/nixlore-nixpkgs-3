From: "M-Gregoire" <M-Gregoire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stack overflow when trying to upgrade to 20.03
Date: Wed, 22 Apr 2020 12:06:56 +0000
Message-ID: <85767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85767
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello everyone, 

I'm trying to upgrade from 19.09 to 20.03 but I'm encountering a weird issue. 

I've changed my config according to the release note, updated my channels and tried `nixos-rebuild switch --upgrade` but I always get a stack overflow error. 

`--show-trace` doesn't give any extra information. 

I tried setting `ulimit -s 100000` as per https://github.com/NixOS/nixpkgs/issues/42379#issuecomment-459978085 but it didn't work.

I also disabled every overlay that uses `unstable` after reading https://github.com/NixOS/nixpkgs/issues/84995 without success.

Weird thing is, I can deploy to another host (with `nixops`) which share a good part of my config but can't on this computer.

I'm not sure how I can diagnose this issue. Any idea?

Thank you for any help you can provide.

**Error**
```yaml
sudo nixos-rebuild switch --show-trace --upgrade
building Nix...
building the system configuration...
error: stack overflow (possible infinite recursion)
```

**Metadata**
```yaml
- system: `"x86_64-linux"`
 - host os: `Linux 5.4.33, NixOS, 19.09.git.b6c7259c4d0 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.03.1422.1e90c46c2d9"`
 - channels(gregoire): `"nixos-20.03.1422.1e90c46c2d9"`
 - nixpkgs: `/path/to/nixpkgs-release`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85767
