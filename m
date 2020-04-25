From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03] nvidia-docker: failure to find libnvidia-ml.so on LD_LIBRARY_PATH
Date: Sat, 25 Apr 2020 01:07:18 +0000
Message-ID: <83713.c619296052@nixpkgs.nixlore.dev>
In-Reply-To: <83713@nixpkgs.nixlore.dev>
References: <83713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83713#issuecomment-619296052
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding some symlinks manually works. But is not pretty. 
```
docker run --gpus all --rm -it nvidia/cuda:10.2-base bash -c 'ln -sf /usr/lib/x86_64-linux-gnu/libnvidia-ml.so.* /usr/lib/x86_64-linux-gnu/libnvidia-ml.so.1; ln -sf /usr/lib/x86_64-linux-gnu/libcuda.so.* /usr/lib/x86_64-linux-gnu/libcuda.so.1; nvidia-smi'
```

Another approach is to override LD_CONFIG_PATH and mount in the host's drivers:
```
docker run --gpus all -v '/run/opengl-driver/lib:/lib/cuda:ro' --env LD_LIBRARY_PATH=/lib/cuda nvidia/cuda:10.2-base nvidia-smi
```

Seems like this has something to do with ldconfig not liking patchelf'd libraries: 
https://github.com/NixOS/patchelf/issues/44
https://github.com/NixOS/nixpkgs/issues/27999

It also seems others have addressed the problem before: https://github.com/NixOS/nixpkgs/pull/51733 but those fixes are not working anymore.
