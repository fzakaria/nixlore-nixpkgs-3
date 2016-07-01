From: "artuuge" <artuuge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpp_ethereum: init at 1.2.9
Date: Fri, 01 Jul 2016 23:03:27 +0000
Message-ID: <16600.c230065093@nixpkgs.nixlore.dev>
In-Reply-To: <16600@nixpkgs.nixlore.dev>
References: <16600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16600#issuecomment-230065093
X-GitHub-Login: artuuge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a better way to handle the choice between CUDA, AMD, Beignet, or any other option via the `ocl-icd` package. For example, on a computer with an NVIDIA card, I have a symbolic link `/etc/OpenCL/vendors/nvidia.icd`, which must be picked up at run-time. I have made a new commit, but I still need to test it. It makes the whole script look more clean since the logic of selecting a GPU driver is separated from what the package is actually about.
