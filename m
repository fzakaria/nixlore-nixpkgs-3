From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoom-us broken on 19.09
Date: Tue, 26 Nov 2019 15:56:08 +0000
Message-ID: <74273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74273
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`zoom-us` appears to be broken due to a Qt version mismatch.

**To Reproduce**
```bash
$ strace zoom-us 2>&1 | grep qtbase-5
<...>
lstat("/nix/store/d03y3mqsz337irsgymnj0yvjq5xji2fk-qtbase-5.9.7-bin", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/d03y3mqsz337irsgymnj0yvjq5xji2fk-qtbase-5.9.7-bin/lib", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/d03y3mqsz337irsgymnj0yvjq5xji2fk-qtbase-5.9.7-bin/lib/qt-5.9.7", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/d03y3mqsz337irsgymnj0yvjq5xji2fk-qtbase-5.9.7-bin/lib/qt-5.9.7/plugins", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/d03y3mqsz337irsgymnj0yvjq5xji2fk-qtbase-5.9.7-bin/lib/qt-5.9.7/plugins/bearer", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/d03y3mqsz337irsgymnj0yvjq5xji2fk-qtbase-5.9.7-bin/lib/qt-5.9.7/plugins/bearer/libqconnmanbearer.so", {st_mode=S_IFREG|0555, st_size=231864, ...}) = 0
openat(AT_FDCWD, "/nix/store/d03y3mqsz337irsgymnj0yvjq5xji2fk-qtbase-5.9.7-bin/lib/qt-5.9.7/plugins/bearer/libqconnmanbearer.so", O_RDONLY|O_CLOEXEC) = 30
lstat("/nix/store/d03y3mqsz337irsgymnj0yvjq5xji2fk-qtbase-5.9.7-bin", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/d03y3mqsz337irsgymnj0yvjq5xji2fk-qtbase-5.9.7-bin/lib", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/d03y3mqsz337irsgymnj0yvjq5xji2fk-qtbase-5.9.7-bin/lib/qt-5.9.7", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/d03y3mqsz337irsgymnj0yvjq5xji2fk-qtbase-5.9.7-bin/lib/qt-5.9.7/plugins", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/d03y3mqsz337irsgymnj0yvjq5xji2fk-qtbase-5.9.7-bin/lib/qt-5.9.7/plugins/bearer", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/d03y3mqsz337irsgymnj0yvjq5xji2fk-qtbase-5.9.7-bin/lib/qt-5.9.7/plugins/bearer/libqgenericbearer.so", {st_mode=S_IFREG|0555, st_size=84408, ...}) = 0
openat(AT_FDCWD, "/nix/store/d03y3mqsz337irsgymnj0yvjq5xji2fk-qtbase-5.9.7-bin/lib/qt-5.9.7/plugins/bearer/libqgenericbearer.so", O_RDONLY|O_CLOEXEC) = 30
lstat("/nix/store/d03y3mqsz337irsgymnj0yvjq5xji2fk-qtbase-5.9.7-bin", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/d03y3mqsz337irsgymnj0yvjq5xji2fk-qtbase-5.9.7-bin/lib", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/d03y3mqsz337irsgymnj0yvjq5xji2fk-qtbase-5.9.7-bin/lib/qt-5.9.7", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/d03y3mqsz337irsgymnj0yvjq5xji2fk-qtbase-5.9.7-bin/lib/qt-5.9.7/plugins", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/d03y3mqsz337irsgymnj0yvjq5xji2fk-qtbase-5.9.7-bin/lib/qt-5.9.7/plugins/bearer", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/d03y3mqsz337irsgymnj0yvjq5xji2fk-qtbase-5.9.7-bin/lib/qt-5.9.7/plugins/bearer/libqnmbearer.so", {st_mode=S_IFREG|0555, st_size=252344, ...}) = 0
openat(AT_FDCWD, "/nix/store/d03y3mqsz337irsgymnj0yvjq5xji2fk-qtbase-5.9.7-bin/lib/qt-5.9.7/plugins/bearer/libqnmbearer.so", O_RDONLY|O_CLOEXEC) = 30
stat("/nix/store/4zj8iijvl8xfkv8m7mr1mgsvfjwhcg3b-qtbase-5.12.3-bin/lib/qt-5.12.3/plugins/bearer/.", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
openat(AT_FDCWD, "/nix/store/4zj8iijvl8xfkv8m7mr1mgsvfjwhcg3b-qtbase-5.12.3-bin/lib/qt-5.12.3/plugins/bearer", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 30
lstat("/nix/store/4zj8iijvl8xfkv8m7mr1mgsvfjwhcg3b-qtbase-5.12.3-bin", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/4zj8iijvl8xfkv8m7mr1mgsvfjwhcg3b-qtbase-5.12.3-bin/lib", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/4zj8iijvl8xfkv8m7mr1mgsvfjwhcg3b-qtbase-5.12.3-bin/lib/qt-5.12.3", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/4zj8iijvl8xfkv8m7mr1mgsvfjwhcg3b-qtbase-5.12.3-bin/lib/qt-5.12.3/plugins", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/4zj8iijvl8xfkv8m7mr1mgsvfjwhcg3b-qtbase-5.12.3-bin/lib/qt-5.12.3/plugins/bearer", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/4zj8iijvl8xfkv8m7mr1mgsvfjwhcg3b-qtbase-5.12.3-bin/lib/qt-5.12.3/plugins/bearer/libqconnmanbearer.so", {st_mode=S_IFREG|0555, st_size=231864, ...}) = 0
openat(AT_FDCWD, "/nix/store/4zj8iijvl8xfkv8m7mr1mgsvfjwhcg3b-qtbase-5.12.3-bin/lib/qt-5.12.3/plugins/bearer/libqconnmanbearer.so", O_RDONLY|O_CLOEXEC) = 30
lstat("/nix/store/4zj8iijvl8xfkv8m7mr1mgsvfjwhcg3b-qtbase-5.12.3-bin", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/4zj8iijvl8xfkv8m7mr1mgsvfjwhcg3b-qtbase-5.12.3-bin/lib", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/4zj8iijvl8xfkv8m7mr1mgsvfjwhcg3b-qtbase-5.12.3-bin/lib/qt-5.12.3", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/4zj8iijvl8xfkv8m7mr1mgsvfjwhcg3b-qtbase-5.12.3-bin/lib/qt-5.12.3/plugins", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/4zj8iijvl8xfkv8m7mr1mgsvfjwhcg3b-qtbase-5.12.3-bin/lib/qt-5.12.3/plugins/bearer", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/4zj8iijvl8xfkv8m7mr1mgsvfjwhcg3b-qtbase-5.12.3-bin/lib/qt-5.12.3/plugins/bearer/libqgenericbearer.so", {st_mode=S_IFREG|0555, st_size=84408, ...}) = 0
openat(AT_FDCWD, "/nix/store/4zj8iijvl8xfkv8m7mr1mgsvfjwhcg3b-qtbase-5.12.3-bin/lib/qt-5.12.3/plugins/bearer/libqgenericbearer.so", O_RDONLY|O_CLOEXEC) = 30
lstat("/nix/store/4zj8iijvl8xfkv8m7mr1mgsvfjwhcg3b-qtbase-5.12.3-bin", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/4zj8iijvl8xfkv8m7mr1mgsvfjwhcg3b-qtbase-5.12.3-bin/lib", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/4zj8iijvl8xfkv8m7mr1mgsvfjwhcg3b-qtbase-5.12.3-bin/lib/qt-5.12.3", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/4zj8iijvl8xfkv8m7mr1mgsvfjwhcg3b-qtbase-5.12.3-bin/lib/qt-5.12.3/plugins", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/4zj8iijvl8xfkv8m7mr1mgsvfjwhcg3b-qtbase-5.12.3-bin/lib/qt-5.12.3/plugins/bearer", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/4zj8iijvl8xfkv8m7mr1mgsvfjwhcg3b-qtbase-5.12.3-bin/lib/qt-5.12.3/plugins/bearer/libqnmbearer.so", {st_mode=S_IFREG|0555, st_size=252344, ...}) = 0
openat(AT_FDCWD, "/nix/store/4zj8iijvl8xfkv8m7mr1mgsvfjwhcg3b-qtbase-5.12.3-bin/lib/qt-5.12.3/plugins/bearer/libqnmbearer.so", O_RDONLY|O_CLOEXEC) = 30
openat(AT_FDCWD, "/nix/store/d03y3mqsz337irsgymnj0yvjq5xji2fk-qtbase-5.9.7-bin/lib/qt-5.9.7/plugins/bearer/libqconnmanbearer.so", O_RDONLY|O_CLOEXEC) = 31
openat(AT_FDCWD, "/nix/store/d03y3mqsz337irsgymnj0yvjq5xji2fk-qtbase-5.9.7-bin/lib/qt-5.9.7/plugins/bearer/libqgenericbearer.so", O_RDONLY|O_CLOEXEC) = 32
openat(AT_FDCWD, "/nix/store/d03y3mqsz337irsgymnj0yvjq5xji2fk-qtbase-5.9.7-bin/lib/qt-5.9.7/plugins/bearer/libqnmbearer.so", O_RDONLY|O_CLOEXEC) = 32
```
**Expected behavior**

Zoom launches successfully.

**Additional context**
I'm running the proprietary NVIDIA drivers

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.11, NixOS, 19.09.1320.4ad6f1404a8 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1320.4ad6f1404a8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: zoom-us
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74273
