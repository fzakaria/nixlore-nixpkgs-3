From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectral: v2019-03-03 -> v2019-08-15
Date: Mon, 29 Jul 2019 09:02:09 +0000
Message-ID: <65354.c515908819@nixpkgs.nixlore.dev>
In-Reply-To: <65354@nixpkgs.nixlore.dev>
References: <65354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65354#issuecomment-515908819
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I can see it's loading both qtbase 5.12.0 and 5.12.3. I think it found about it by looking inside my nix profile:
```
lstat("/nix/var/nix/profiles", {st_mode=S_IFDIR|0755, st_size=4096, ...}) = 0
lstat("/nix/var/nix/profiles/per-user", {st_mode=S_IFDIR|S_ISVTX|0777, st_size=4096, ...}) = 0
lstat("/nix/var/nix/profiles/per-user/rnhmjoj", {st_mode=S_IFDIR|0755, st_size=4096, ...}) = 0
lstat("/nix/var/nix/profiles/per-user/rnhmjoj/profile", {st_mode=S_IFLNK|0777, st_size=16, ...}) = 0
lstat("/nix/var/nix/profiles/per-user/rnhmjoj/profile-191-link", {st_mode=S_IFLNK|0777, st_size=60, ...}) = 0
lstat("/nix", {st_mode=S_IFDIR|0755, st_size=4096, ...}) = 0
lstat("/nix/store", {st_mode=S_IFDIR|S_ISVTX|0775, st_size=5107712, ...}) = 0
lstat("/nix/store/2hk43911y2addhkcai4zblnihmwrvsj6-user-environment", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/2hk43911y2addhkcai4zblnihmwrvsj6-user-environment/lib", {st_mode=S_IFLNK|0777, st_size=65, ...}) = 0
lstat("/nix", {st_mode=S_IFDIR|0755, st_size=4096, ...}) = 0
lstat("/nix/store", {st_mode=S_IFDIR|S_ISVTX|0775, st_size=5107712, ...}) = 0
lstat("/nix/store/7bvh4ydpza5cfhd7rw7pfrgc2bhrqqni-qtbase-5.12.0-bin", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/7bvh4ydpza5cfhd7rw7pfrgc2bhrqqni-qtbase-5.12.0-bin/lib", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/7bvh4ydpza5cfhd7rw7pfrgc2bhrqqni-qtbase-5.12.0-bin/lib/qt-5.12", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/7bvh4ydpza5cfhd7rw7pfrgc2bhrqqni-qtbase-5.12.0-bin/lib/qt-5.12/plugins", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/7bvh4ydpza5cfhd7rw7pfrgc2bhrqqni-qtbase-5.12.0-bin/lib/qt-5.12/plugins/platforms", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
lstat("/nix/store/7bvh4ydpza5cfhd7rw7pfrgc2bhrqqni-qtbase-5.12.0-bin/lib/qt-5.12/plugins/platforms/libqminimal.so", {st_mode=S_IFREG|0555, st_size=149584, ...}) = 0

```
