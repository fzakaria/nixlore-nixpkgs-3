From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUDA kernel/userspace interface issue due to cuda.so.1
Date: Sat, 09 Apr 2022 07:04:28 +0000
Message-ID: <11390.c1093760538@nixpkgs.nixlore.dev>
In-Reply-To: <11390@nixpkgs.nixlore.dev>
References: <11390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11390#issuecomment-1093760538
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you use the nvidia x11 drivers you get `libcuda.so` in `/run/opengl-drivers/lib`. Derivations need to use `addOpenGLRunpath` which extends the RPATH with that path so libraries will be able to find `libcuda.so`.
