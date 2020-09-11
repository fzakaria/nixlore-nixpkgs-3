From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: init at 2020.Q2.5
Date: Fri, 11 Sep 2020 07:40:42 +0000
Message-ID: <82305.c690932210@nixpkgs.nixlore.dev>
In-Reply-To: <82305@nixpkgs.nixlore.dev>
References: <82305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82305#issuecomment-690932210
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think both, RADV (the default AMD Vulkan driver which is part of mesa and installed when you set `hardware.opengl.enable = true;`) and amdvlk need the amdgpu kernel module, i.e. they do not work on pre-GCN GPUs where only the radeon kernel module is supported.
For early GCN GPUs, the amdgpu driver has to be explicitly enabled: https://wiki.archlinux.org/index.php/AMDGPU#Enable_Southern_Islands_(SI)_and_Sea_Islands_(CIK)_support
