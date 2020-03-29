From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03] nvidia-docker: failure to find libnvidia-ml.so on LD_LIBRARY_PATH
Date: Sun, 29 Mar 2020 23:00:58 +0000
Message-ID: <83713.c605715550@nixpkgs.nixlore.dev>
In-Reply-To: <83713@nixpkgs.nixlore.dev>
References: <83713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83713#issuecomment-605715550
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
~/Repositories
❯ echo $LD_LIBRARY_PATH 
/run/opengl-driver/lib:/run/opengl-driver-32/lib   

~/Repositories 
❯ ls /run/opengl-driver/lib/libnvidia-ml.so 
/run/opengl-driver/lib/libnvidia-ml.so   

~/Repositories
❯ docker run --gpus all nvidia/cuda:10.0-base nvidia-smi 
NVIDIA-SMI couldn't find libnvidia-ml.so library in your system. Please make sure that 
the NVIDIA Display Driver is properly installed and present in your system. Please also
try adding directory that contains libnvidia-ml.so to your system PATH.
```
