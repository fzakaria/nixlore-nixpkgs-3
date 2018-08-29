From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Finding the right libcuda.so in the LD_LIBRARY_PATH when running Tensorflow with CUDA in Docker
Date: Wed, 29 Aug 2018 07:50:14 +0000
Message-ID: <45734.c416859281@nixpkgs.nixlore.dev>
In-Reply-To: <45734@nixpkgs.nixlore.dev>
References: <45734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45734#issuecomment-416859281
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I found that you need to bind mount: `/nix/store/gc779g2i2046prsxby8k1v92b0nfs2ix-nvidia-x11-390.67-4.17.6/lib` and you need to get `/dev/nvidia0`, `/dev/nvidiactl` and `/dev/nvidia-uvm`, and then everything works.
