From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot depend on pytorch + CUDA in sandboxed build
Date: Fri, 25 Jan 2019 16:10:20 +0000
Message-ID: <51671.c457624413@nixpkgs.nixlore.dev>
In-Reply-To: <51671@nixpkgs.nixlore.dev>
References: <51671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51671#issuecomment-457624413
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error from `torch._C` is misleading, the actual error is in `import torch._nvrtc`, which cannot find `libcuda.so.1`.
