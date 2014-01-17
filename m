From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenJDK cannot be installed because of strange file collision
Date: Fri, 17 Jan 2014 10:57:41 +0000
Message-ID: <1535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1535
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the following collision:

```
$ nix-env -p /tmp/test -iA jdk
installing `openjdk-7u40b43'
building path(s) `/nix/store/x0d1s2qa0iy71n3v1l5wllhw27cvdcnz-user-environment'
collision between `/nix/store/n96llzbwnffn7ycwq0brm0kbbg3wjk46-openjdk-7u40b43/bin/java' and `/nix/store/fj90f1gagz2iyipbmzc78rz3aas88zaj-openjdk-7u40b43-jre/bin/java'; use `nix-env --set-flag priority NUMBER PKGNAME' to change the priority of one of the conflicting packages
builder for `/nix/store/lr6rwgsy5pkcl19cx8kw1lk3jz3lckys-user-environment.drv' failed with exit code 2
error: build of `/nix/store/lr6rwgsy5pkcl19cx8kw1lk3jz3lckys-user-environment.drv' failed
```

What I don't understand is why this collision is happening in the first place? I'm installing this package into an empty profile!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1535
