From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: init at 2020.Q2.5
Date: Fri, 11 Sep 2020 05:00:32 +0000
Message-ID: <82305.c690874290@nixpkgs.nixlore.dev>
In-Reply-To: <82305@nixpkgs.nixlore.dev>
References: <82305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82305#issuecomment-690874290
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so, to enable the vulkan drivers, you just need to add amdvlk to hardware.opengl.extraPackages and then it's done ?

You don't actually have to do anything to use Vulkan drivers ;). If you have `hardware.opengl.enable = true;`, the Mesa Vulkan driver for `amdgpu` will be used. By putting `amdvlk` in `extraPackages`, you add this driver as an additional option.
