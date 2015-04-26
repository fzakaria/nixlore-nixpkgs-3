From: "manpages" <manpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Blender's GPU support
Date: Sun, 26 Apr 2015 22:11:17 +0000
Message-ID: <7582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7582
X-GitHub-Login: manpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Arch Linux I didn't have problems with this GPU

```
λ lspci | grep -i vga
01:00.0 VGA compatible controller: NVIDIA Corporation GK104 [GeForce GTX 680] (rev a1)
```

rendering with this script

```
import bpy
bpy.context.scene.render.engine = 'CYCLES'
bpy.data.scenes['Scene'].cycles.samples=5000
bpy.context.scene.cycles.device = 'GPU'
```

calling it like this

```
time blender \
  -b "$1" \
  -o "/tmp/${1}$(date --iso-8601=seconds)" \
  -F JPEG \
  -P ~/bin/blender/gpurender.py \
  -x 1 -f 1
```

on NixOS, however, I can't get it to work neither with overriding cudaSupport to true, nor with hardcoding cuda toolkit and cudaSupport into blender expression.

I'd love to contribute to fixing this issue, but don't know how to proceed. Can somebody at least report that they can render a blender project on a GPU and provide an expression that makes it possible?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7582
