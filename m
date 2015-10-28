From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_vdirsyncer:_0.6.0_=E2=86=92_0.7.0?=
Date: Wed, 28 Oct 2015 17:11:52 +0000
Message-ID: <10671.c151913170@nixpkgs.nixlore.dev>
In-Reply-To: <10671@nixpkgs.nixlore.dev>
References: <10671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10671#issuecomment-151913170
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand what travis is doing:

```
[...]
The invocation of "nix-build -A vdirsyncer -A python35Packages.click-log -A pypyPackages.click-log -A pypyPackages.click-threading -A python35Packages.click-threading -A khard -A khal -A python34Packages.click-threading -A python27Packages.click-threading -A python27Packages.click-log -A python34Packages.click-log /home/travis/.nox/nixpkgs" failed
```

why does it try to install `khard`? It is not a dependency of vdirsyncer. And khard is the one failing, not vdirsyncer.
