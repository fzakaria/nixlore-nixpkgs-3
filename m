From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu-pro no longer works on unstable
Date: Thu, 11 Jan 2018 16:58:57 +0000
Message-ID: <33619.c356991967@nixpkgs.nixlore.dev>
In-Reply-To: <33619@nixpkgs.nixlore.dev>
References: <33619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33619#issuecomment-356991967
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj Ah, yeah, my bad, I was looking at the default in mesa/default.nix.

I do still have `hardware.opengl.s3tcSupport` enabled, but I'm not totally sure what the implications are of using s2tc.  I would suggest enabling it if you're not worried about patents.

As for the actual problem here, I am still getting an undefined `xreallocarray` in the xorg drivers.  It seems to have been broken (if you ignore the underlying brokenness of having binary blob xorg drivers) by the glibc upgrade in 9bb67d5c1e546968fa3d195f0bcad82414243566.  This is when `Xorg` stopped exporting `xreallocarray`.

I will try to track down exactly why that changed, but rather than trying to reintroduce it to xorg, the best solution is probably to compile our own .so and add it as a dependency in these amd libraries, similar to [this beauty](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/unity3d/default.nix#L56).  That is assuming `xreallocarray` is trivial, but it should be.
