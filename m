From: "aniketd" <aniketd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: display-manager.service fails to start #2
Date: Mon, 13 Apr 2020 06:10:12 +0000
Message-ID: <74736.c612767242@nixpkgs.nixlore.dev>
In-Reply-To: <74736@nixpkgs.nixlore.dev>
References: <74736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74736#issuecomment-612767242
X-GitHub-Login: aniketd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a solution that works - using `boot.kernelPackages = pkgs.linuxPackages_5_4;` (for now), but using the `unstable` channel. This unfortunately does not work on the `19.09` channel. Corresponding discussion [on discourse](https://discourse.nixos.org/t/working-amdgpu-configurations/2305/13)
