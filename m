From: "Ninlives" <Ninlives@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Sun, 13 Oct 2019 06:20:45 +0000
Message-ID: <66601.c541390518@nixpkgs.nixlore.dev>
In-Reply-To: <66601@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#issuecomment-541390518
X-GitHub-Login: Ninlives
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @gnidorah , thanks for your reply, but neither remove `hardware.nvidia.prime.sync.enable = true;` nor `LD_LIBRARY_PATH=/run/opengl-driver/lib nvidia-settings` seems to make any difference :(

Edit: oh, I should set `services.xserver.videoDrivers = [ "nvidia" ];`. What's the issue if `prime.sync` and `prime.offload` are both enabled? Seems to work fine on my device...
