From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Finding the right libcuda.so in the LD_LIBRARY_PATH when running Tensorflow with CUDA in Docker
Date: Wed, 29 Aug 2018 07:49:40 +0000
Message-ID: <45734.c416859112@nixpkgs.nixlore.dev>
In-Reply-To: <45734@nixpkgs.nixlore.dev>
References: <45734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45734#issuecomment-416859112
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CUDA library version must always match that of the kernel module, I don't think that there is a way around that. In particular Docker is of no help because it does not virtualize the kernel. You need to install a compatible kernel module in the host OS.
