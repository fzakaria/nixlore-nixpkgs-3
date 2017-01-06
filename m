From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdgpu-pro: 16.40 -> 16.50
Date: Fri, 06 Jan 2017 22:41:35 +0000
Message-ID: <21502.c271030273@nixpkgs.nixlore.dev>
In-Reply-To: <21502@nixpkgs.nixlore.dev>
References: <21502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21502#issuecomment-271030273
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds good.  Could you post the output of `glxinfo`, and your kernel version?

You can test vdpau with most media players, for example `mpv --hwdec=vdpau`.  It should print something in stderr about using vdpau and then play the video properly.

You can test vulkan with (in that nixpkgs dir) `nix-build -A vulkan-loader.demos && cd results-demos/bin && ./smoketest` (I hope that's right, I'm not on my pc atm).  You can also run `tri` and `cube` in that directory (optionally with `--validate`).  Note that the `cd` is intentional because these demos require running in the bin dir.

Post whatever logs you have for failures, including the errors from dota2.

You can also run with `VK_LOADER_DEBUG=all` to get a bit more output if it's failing to load the driver.

As for OpenCL I never really found a canonical test case for it.  Some people have reported using an OpenCL renderer in blender, but that's not exactly light weight.  If you find anything, let me know, but don't worry if you can't test it.

Other than that, it would be nice to confirm that 32-bit opengl works.  You could `nix-build` a 32-bit glxgears, or just run steam.

If opengl works and you don't have major stability problems I think we should merge this.  AMD tend to kill the download links for old drivers without warning.
