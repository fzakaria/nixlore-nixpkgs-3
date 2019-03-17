From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan applications no longer work
Date: Sun, 17 Mar 2019 19:42:56 +0000
Message-ID: <57770.c473707725@nixpkgs.nixlore.dev>
In-Reply-To: <57770@nixpkgs.nixlore.dev>
References: <57770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57770#issuecomment-473707725
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shirona good question.  I think we should make something like a NixOS module that would set up  `/run/opengl-driver/share/vulkan/` with optional drivers? This is currently done by the rather confusingly named https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/opengl.nix module, which populates it with the drivers from `pkgs.mesa_drivers` for originally opengl but also for vulkan

I don't think it would hurt to make a separate vulkan NixOS module that can load drivers that are not shipped with `mesa`, which the current `opengl` module doesn't seem to allow.

but we should probably let someone who maintains the graphics stuff from NixOS chime in. Though it is not very clear from that module who is normally responsible for that
