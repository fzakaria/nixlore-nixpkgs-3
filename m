From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amdgpu driver with newest kernel has no display at all
Date: Thu, 30 Aug 2018 14:06:46 +0000
Message-ID: <44183.c417331929@nixpkgs.nixlore.dev>
In-Reply-To: <44183@nixpkgs.nixlore.dev>
References: <44183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44183#issuecomment-417331929
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming that #44575 is in master (and I assume it is; manually clearing the shader cache didn't work), there's still an unrelated problem on master with a Ryzen 2400G:

1. Boot using Linux 4.18
1. stage1 banner is displayed
1. `^@` is printed after a few seconds. 
1. About half a second later, the screen freezes
1. The `^@`, and other messages previously on the screen are still displayed (cursor stops blinking, though). 
1. SSH is possible

Don't know of another distro with a live ISO on 4.18 to test. 4.14 works, but doesn't support the GPU, so it uses llvmpipe (at full resolution, which may be relevant, but probably not).
