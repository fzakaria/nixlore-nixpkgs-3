From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: etcdctl fails to add user
Date: Sat, 20 Aug 2016 17:00:20 +0000
Message-ID: <17872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17872
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`etcdctl user add vault` fails with the following output:

```
$ etcdctl user add vault
New password:
Error reading password: failed turning off console echo for password entry:
 no such file or directory
```

It looks like it fails to `stty -echo` and so crashes immediately.
### Steps to reproduce

Install `etcd`, and type `etcdctl user add vault` in the console.
## Technical details
- System: NixOS 16.09.git.670801a (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09.git.670801aM"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17872
