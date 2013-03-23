From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix broken on FreeBSD 9.1
Date: Sat, 23 Mar 2013 17:29:37 +0000
Message-ID: <403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I sucessfuly compiled nix 1.5.1 on FreeBSD 9.1 for x86_64. Then I used those binaries to install Nix using the official Hydra channel. Those binaries from Hydra, however, don't seem to work:

```
$ nix-env -iA nixpkgs.bash
installing `bash-4.2-p42'
error: substituter `/nix/store/8aq8xpg0i1s410dj6hzbyg5fxrg0qb7d-nix-1.5.1/libexec/nix/substituters/download-using-manifests.pl' failed: Shared object "libutil.so.8" not found, required by "perl"
```

The library is there, though:

```
$ find /nix/store -name libutil*
/nix/store/8aq8xpg0i1s410dj6hzbyg5fxrg0qb7d-nix-1.5.1/lib/nix/libutil.la
/nix/store/8aq8xpg0i1s410dj6hzbyg5fxrg0qb7d-nix-1.5.1/lib/nix/libutil.so
/nix/store/8aq8xpg0i1s410dj6hzbyg5fxrg0qb7d-nix-1.5.1/lib/nix/libutil.so.0
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/403
