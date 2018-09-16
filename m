From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glfw broken after move to libglvnd for opengl
Date: Sun, 16 Sep 2018 16:12:27 +0000
Message-ID: <46423.c421789242@nixpkgs.nixlore.dev>
In-Reply-To: <46423@nixpkgs.nixlore.dev>
References: <46423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46423#issuecomment-421789242
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Repro:

```
wget https://ziglang.org/builds/zig-linux-x86_64-master.tar.xz
tar xvf zig-linux-x86_64-master.tar.xz
rm zig-linux-x86_64-master.tar.xz
cd zig-linux-x86_64-*
git clone https://github.com/andrewrk/tetris
cd tetris
nix-shell -p glfw -p epoxy -p libpng
../zig build play
```

Expected: the game window pops up
Actual: `Error: GLX: Failed to load GLX`
