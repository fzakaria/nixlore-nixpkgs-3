From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amdgpu driver with newest kernel has no display at all
Date: Fri, 03 Aug 2018 02:35:16 +0000
Message-ID: <44183.c410126346@nixpkgs.nixlore.dev>
In-Reply-To: <44183@nixpkgs.nixlore.dev>
References: <44183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44183#issuecomment-410126346
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Pneumaticat thanks for confirming.

I guess this still needs more investigation before 18.1 gets released in nixos.

So far the only bug I can find that sounds somewhat similar is: https://bugs.freedesktop.org/show_bug.cgi?id=105904.  You'd think this would be popping up on other distros.  Maybe they have hooks to clear the cache on update?  Maybe it's because we haven't changed llvm versions?

I'll have to take a look at how the shader cache works.  Perhaps we can key the cache using the driver derivation hash or something.  It's certainly worrying that it's vulnerable to this sort of problem, especially across minor version releases.
