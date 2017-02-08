From: "ninegua" <ninegua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 16.50 -> 16.60
Date: Wed, 08 Feb 2017 07:27:48 +0000
Message-ID: <22241.c278250227@nixpkgs.nixlore.dev>
In-Reply-To: <22241@nixpkgs.nixlore.dev>
References: <22241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22241#issuecomment-278250227
X-GitHub-Login: ninegua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, an update on the OpenCL stuff if anyone is interested:

1. It turns out that I need to properly set `OPENCL_VENDOR_PATH` environment variable in order for OpenCL programs to work. Under this directory there must be a `amdocl64.icd` file containing a single line of text that reads `llibamdocl64.so`. 

2. Also, I had to use both the `libOpenCL.so` and `libamdocl64.so` from `amdgpu-pro` installation, the binaries from AMD APP SDK do not seem to work for me. 

3. Likely it also requires having X running, which would have loaded `amdgpu-pro` drivers.

Anyway, I'm happy to report success, that is, until my other RX 470 cards arrive at the door tomorrow :-) I'm going to try multiple GPU setup, and see how far I can push the system.
