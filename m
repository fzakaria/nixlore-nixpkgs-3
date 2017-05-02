From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUDA kernel/userspace interface issue due to cuda.so.1
Date: Tue, 02 May 2017 20:07:47 +0000
Message-ID: <11390.c298746212@nixpkgs.nixlore.dev>
In-Reply-To: <11390@nixpkgs.nixlore.dev>
References: <11390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11390#issuecomment-298746212
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blogle Yup.  The key is that only *libcuda.so** has to match your kernel version.  What you want to do is

* install matching kernel and runtime drivers in ubuntu
* create symlinks to the runtime *libcuda.so** files in a directory somewhere (e.g., */nix/var/nix/lib*)
* set LD_LIBRARY_PATH to be this directory

This will cause your Nix binaries to use the ubuntu runtime libcuda.so and the Nix stuff for the rest.
