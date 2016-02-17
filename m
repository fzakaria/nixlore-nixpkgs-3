From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUDA kernel/userspace interface issue due to cuda.so.1
Date: Wed, 17 Feb 2016 18:09:26 +0000
Message-ID: <11390.c185329263@nixpkgs.nixlore.dev>
In-Reply-To: <11390@nixpkgs.nixlore.dev>
References: <11390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11390#issuecomment-185329263
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes.  I was thinking this morning that perhaps what this ticket is really looking for is the installer script to
1. create a _/nix/lib_ directory (as an example)
2. attempt to symlink any require impure libraries into it from the host OS (e.g., libGL and libcuda)
3. have the users ~/.bash_profile add it to LD_LIRBARY_PATH

Cheers!  -Tyson
