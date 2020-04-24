From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03] nvidia-docker: failure to find libnvidia-ml.so on LD_LIBRARY_PATH
Date: Fri, 24 Apr 2020 17:11:53 +0000
Message-ID: <83713.c619138455@nixpkgs.nixlore.dev>
In-Reply-To: <83713@nixpkgs.nixlore.dev>
References: <83713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83713#issuecomment-619138455
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well this is odd. First error makes sense, as there indeed is a mismatch:
```
> nvidia-docker run --gpus all -v '/nix/store/zvyjqq5170wzhr3fwbzbj9py31qpyvby-nvidia-x11-440.59-5.4.24/lib:/lib/cuda:ro' --env LD_LIBRARY_PATH='/lib/cuda' nvidia/cuda:10.1-base nvidia-smi
Failed to initialize NVML: Driver/library version mismatch
```

```
> docker run --gpus all -v '/nix/store/xr1gd704d9dbfa5qw5dv8gc3l3g9dka6-nvidia-x11-440.82-5.4.32:/lib/cuda:ro' --env LD_LIBRARY_PATH='/lib/cuda' nvidia/cuda:10.1-base nvidia-smi
NVIDIA-SMI couldn't find libnvidia-ml.so library in your system. Please make sure that the NVIDIA Display Driver is properly installed and present in your system.
Please also try adding directory that contains libnvidia-ml.so to your system PATH.
```
