From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pytorch doesn't detect cuda 10-supported card
Date: Tue, 15 Sep 2020 06:19:13 +0000
Message-ID: <75079.c692492075@nixpkgs.nixlore.dev>
In-Reply-To: <75079@nixpkgs.nixlore.dev>
References: <75079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75079#issuecomment-692492075
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No environment variable is needed. Just configure `services.xserver.videoDrivers` and `hardware.opengl.enable`.

It’s reasonable to expect that you need some configuration: the Nvidia driver is a kernel module, and the point of Nix being purely functional is that a derivation can’t reconfigure the system just by existing.

It is confusing (but true) that the options you want for using CUDA without X and OpenGL are named with `xserver` and `opengl`; this could be improved, as could the documentation.
