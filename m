From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gazebo still generate wrong cmake file
Date: Mon, 26 Sep 2016 12:14:02 +0000
Message-ID: <18978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18978
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Package that depends on gazebo fails finding it using cmake. (latest master)
## Technical details

Piece of gazebo cmake file:

```
set(GAZEBO_PLUGIN_PATH "/nix/store/9bavxdfavww2araaa9ykx60lxyvkv88z-gazebo-7.0.0//nix/store/9bavxdfavww2araaa9ykx60lxyvkv88z-gazebo-7.0.0/lib/gazebo-7/plugins")

# The media path contains the location on disk where images,
# materials scripts, shaders, and other related resources are stored.
set(GAZEBO_MEDIA_PATH "/nix/store/9bavxdfavww2araaa9ykx60lxyvkv88z-gazebo-7.0.0/share/gazebo-7/media")

set(GAZEBO_PLUGIN_PATH "/nix/store/9bavxdfavww2araaa9ykx60lxyvkv88z-gazebo-7.0.0//nix/store/9bavxdfavww2araaa9ykx60lxyvkv88z-gazebo-7.0.0/lib/gazebo-7.0/plugins")

# The media path contains the location on disk where images,
# materials scripts, shaders, and other related resources are stored.
set(GAZEBO_MEDIA_PATH "/nix/store/9bavxdfavww2araaa9ykx60lxyvkv88z-gazebo-7.0.0/share/gazebo-7.0/media")
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18978
