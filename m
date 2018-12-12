From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia_x11: 390.87 -> 410.66
Date: Wed, 12 Dec 2018 22:31:38 +0000
Message-ID: <48661.c446769195@nixpkgs.nixlore.dev>
In-Reply-To: <48661@nixpkgs.nixlore.dev>
References: <48661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48661#issuecomment-446769195
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With #51294, every time there needs to be a legacy package, the way most users use it would be through `videoDrivers`, so someone would have to add it there every single time. Though through #49703, you just need add `nvidia` to `videoDrivers` and then set `hardware.nvidia.package` to the desired package and it should give the same results. Also keeps the nvidia packages in its `default.nix` since the exposure is through `config.boot.kernelPackages` instead of searching and matching through `videoDrivers`.
