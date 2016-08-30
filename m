From: "lukasoyen" <lukasoyen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable Intel Vulkan driver for mesa 12.0.1
Date: Tue, 30 Aug 2016 18:59:10 +0000
Message-ID: <17993.c243543702@nixpkgs.nixlore.dev>
In-Reply-To: <17993@nixpkgs.nixlore.dev>
References: <17993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17993#issuecomment-243543702
X-GitHub-Login: lukasoyen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that `mesa` got into `master` I tried some more. But I still failed. All thats left would be [this patch](https://gist.github.com/lummax/50462b3094e8c6e25c536d658bf8fb7c) on top of your https://github.com/NixOS/nixpkgs/commit/26ae67fad54c0bf1f4ef1f03d7f71dc1fbac6014 @vcunat . Building it and linking the files by hand lets me run `vulkaninfo`.

Setting the git repo as a root in `nix-shell` wont apply the changes, and even rebuilding the system based on on my branch wont work. I suspect the configuration in `nixos/modules/hardware/opengl.nix` to be the culprit (Interestingly this `opengl.nix` would now control the creation of the vulkan driver :) ).
