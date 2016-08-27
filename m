From: "lukasoyen" <lukasoyen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable Intel Vulkan driver for mesa 12.0.1
Date: Sat, 27 Aug 2016 21:06:15 +0000
Message-ID: <17993.c242940869@nixpkgs.nixlore.dev>
In-Reply-To: <17993@nixpkgs.nixlore.dev>
References: <17993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17993#issuecomment-242940869
X-GitHub-Login: lukasoyen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds, thats good :)

But as `/run` resides on a read-only partition I used `LD_LIBRARY_PATH`.
- 1 `git checkout <your commit>`
- 2 `nix-build -Q -A mesa_drivers`
- 3 `cp ~/dev/mesa/src/intel/vulkan/intel_icd.json ~/.local/share/vulkan/icd.d`
- 4 load vulkan as per my [`shell.nix`](https://gist.github.com/lummax/f64f24c738c1c2369d4126d3b250cc0d)
- 5 `LD_LIBRARY_PATH=~/dev/nixpkgs/result-drivers/lib vulkaninfo`

This gives a lot of [output](https://gist.github.com/lummax/4819b7a691b4f2d799f0047c9a741cae). It works :)

The missing step would be to include `intel_icd.json` into the right directory. I chose `~/.local/share` as it was easy, but the loader searches a lot of [places](https://gist.github.com/lummax/6382acbd4b334c2d2c1b8713464dce5a) (part of `strace` output). `/etc/vulkan/icd.d` or `/usr/share/vulkan/icd.d` seem the right choice.
