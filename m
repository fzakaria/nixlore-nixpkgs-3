From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: Fix darwin build
Date: Fri, 15 Sep 2017 09:29:51 +0000
Message-ID: <29254.c329731199@nixpkgs.nixlore.dev>
In-Reply-To: <29254@nixpkgs.nixlore.dev>
References: <29254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29254#issuecomment-329731199
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7: I suppose the reason for the build error is the following:
Your build determines you are on macOS 10.12. This makes [valgrind use](https://sourceware.org/git/?p=valgrind.git;a=blob;f=coregrind/m_syswrap/syswrap-darwin.c;h=06708247b444b5d9afd7f6704ea9ba49d8ab545c;hb=refs/heads/master#l9914) the `dyld_kernel_image_info_t` type of `xnu` that was only recently introduced (It seems [xnu-3789.1.32](https://github.com/clemensg/xnu/blame/master/osfmk/mach/dyld_kernel.h)?), but we don't ship a `xnu` in nixpkgs that recent.
So assuming this analysis is correct, I guess this narrows our options down to:
- Make the `valgrind` build think the macOS version is 10.11 regardless the actual system
- Add a more recent `xnu` for 10.12. (Which I'm pretty sure you could teach me considering [your contributions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/apple-source-releases/default.nix) )

What would you suggest?
