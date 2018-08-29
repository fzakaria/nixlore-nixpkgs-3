From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Finding the right libcuda.so in the LD_LIBRARY_PATH when running Tensorflow with CUDA in Docker
Date: Wed, 29 Aug 2018 07:30:05 +0000
Message-ID: <45734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45734
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tensorflowWithCuda derivation appears to bundle the `/nix/store/*-nvidia-x11-390.25-4.14.32` artifact along with it. This seems to work when working inside a NixOS machine due to the `$LD_LIBRARY_PATH` being set to `/run/opengl-drivers/lib`. To test this, I ran `LD_LIBRARY_PATH='' ./result/bin/app`, and this resulted in an error about the the kernel and cuda driver version:

```
2018-08-29 17:22:10.992066: E tensorflow/stream_executor/cuda/cuda_diagnostics.cc:303] kernel version 390.67.0 does not match DSO version 390.25.0 -- cannot find working devices in this configuration
```

I then used the `docker.buildImage` function to turn this into a docker image. Everything works normally except this driver mismatch.

My initial solution was to use these 2 `docker run` options:.

```
--env LD_LIBRARY_PATH='/lib'
--volume='/nix/store/gc779g2i2046prsxby8k1v92b0nfs2ix-nvidia-x11-390.67-4.17.6/lib/libcuda.so.390.67:/lib/libcuda.so.1:ro'
```

However, it still fails because this time it wants to get the `libnvidia-fatbinaryloader.so`.

Now I imagined in this case it makes sense to try to bind mount the entire `/run/opengl-driver/lib`, however this doesn't work because all the shared objects there are symlinks, and symlinks inside bind mounts don't work inside Docker.

Is there a solution to this using `docker.buildImage` or is there something else that can be done?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45734
