From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pytorch doesn't detect cuda 10-supported card
Date: Tue, 15 Sep 2020 04:50:52 +0000
Message-ID: <75079.c692462344@nixpkgs.nixlore.dev>
In-Reply-To: <75079@nixpkgs.nixlore.dev>
References: <75079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75079#issuecomment-692462344
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@newkozlukov `hardware.opengl.enable` is that way. The reason it’s not needed for `nvidia-smi` is that `nvidia-smi` is part of the `nvidia_x11` package.

To improve the UX, maybe `hardware.opengl.enable` should be auto-enabled when you add `nvidia` to `services.xserver.videoDrivers`? Right now it’s only auto-enabled by `services.xserver.enable`—but if you’re enabling the `nvidia` driver without enabling X, it’s almost certainly because you want to use CUDA.
