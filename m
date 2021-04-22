From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pytorch doesn't detect cuda 10-supported card
Date: Thu, 22 Apr 2021 07:43:42 +0000
Message-ID: <75079.c824619137@nixpkgs.nixlore.dev>
In-Reply-To: <75079@nixpkgs.nixlore.dev>
References: <75079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75079#issuecomment-824619137
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm just finding this issue because someone pointed me to it, but have you tried setting `LD_PRELOAD="/run/opengl-driver/lib/libcuda.so"` for the python invocation. This will only work on nixos. On other systems you'll have to go find `libcuda.so`.
CC @nh2 who helped me with this.
