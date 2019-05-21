From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update cgminer
Date: Tue, 21 May 2019 17:35:23 +0000
Message-ID: <25039.c494486669@nixpkgs.nixlore.dev>
In-Reply-To: <25039@nixpkgs.nixlore.dev>
References: <25039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25039#issuecomment-494486669
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just stumbled across cgminer while looking for things that set LD_LIBRARY_PATH=/run/opengl-driver/lib in order to turn it into RUNPATH (related to #60985). I then saw that the current cgminer package uses `amdappsdk` and on my NVidia system this doesn't do anything useful (`cgminer --ndevs` fails). Replacing the AMD dependencies with `ocl-headers` and `ocl-icd` fixed that (at least `--ndevs` works, testing actual functions seems nontrivial):

```
/cgminer/bin/cgminer --ndevs
 [2019-05-21 19:22:02] CL Platform 0 vendor: NVIDIA Corporation                    
 [2019-05-21 19:22:02] CL Platform 0 name: NVIDIA CUDA                    
 [2019-05-21 19:22:02] CL Platform 0 version: OpenCL 1.2 CUDA 10.1.173                    
 [2019-05-21 19:22:02] Platform 0 devices: 1                    
 [2019-05-21 19:22:02]  0       GeForce GTX 1060                    
 [2019-05-21 19:22:02] 1 GPU devices max detected
```

Should I submit a PR to replace AMD deps? Also cgminer is the only package in nixpkgs using `amdappsdk` and `amdadlsdk` which are deprecated anyway, so we could remove those then.

Does anyone even use this version of cgminer at all? If we think not we could remove the current cgminer package.
