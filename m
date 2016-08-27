From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable Intel Vulkan driver for mesa 12.0.1
Date: Sat, 27 Aug 2016 20:08:25 +0000
Message-ID: <17993.c242938068@nixpkgs.nixlore.dev>
In-Reply-To: <17993@nixpkgs.nixlore.dev>
References: <17993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17993#issuecomment-242938068
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lummax, you only need to rebuild the mesa drivers, I think:
1. get into a git checkout with my commit
2. `$ nix-build -Q -A mesa_drivers`
3. `$ ls -l ./result-drivers/lib/libvulkan* # to verify you got it right`
4. `$ sudo mv /run/opengl-drivers{,-original} && sudo ln -s "$(readlink ./result-drivers)" /run/opengl-drivers`
