From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsi686Linux magic
Date: Tue, 17 Jun 2014 07:34:05 +0000
Message-ID: <2994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2994
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something is wrong, as IMHO it doesn't do (exactly) what it's supposed to do:

```
$ nix-instantiate --argstr system i686-linux -A linux_3_14 --dry-run
/nix/store/0z0km3l5bmd2lzb4zq4vy29i33jgih1b-linux-3.14.6.drv
```

```
$ nix-instantiate -A pkgsi686Linux.linux_3_14 --dry-run
/nix/store/c8abapb26gkymajcxv8g7kf8hqbn5br9-linux-3.14.6.drv
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2994
