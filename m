From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vulkan / amdgpu-pro update
Date: Sun, 06 Nov 2016 19:12:36 +0000
Message-ID: <19936.c258702945@nixpkgs.nixlore.dev>
In-Reply-To: <19936@nixpkgs.nixlore.dev>
References: <19936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19936#issuecomment-258702945
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that's unfortunate. It might still be best to use `/run/opengl-driver` so that if this is fixed in the future, the vulkan infrastructure benefits as well. Unless there's a good reason why it isn't pinned to the booted system?

It seems like there's a general need for a mechanism for certain packages to always be exclusively visible from the booted system, and if `/run/opengl-driver` is not that mechanism, then one should be created. I don't have a great sense of how to go about that, unfortunately.

In any case, this appears to be a fundamental problem with NixOS, and IMO shouldn't block progress on vulkan support. I'm still in favor of using `/run/opengl-driver` for kernel-sensitive ICDs and related components in the interest of making this issue easier to fix in the future. It's also consistent with the already-merged intel vulkan ICD. As it stands, this PR will produce a loader that does not work on intel systems without manually clobbering environment variables.

Perhaps the easiest fix to this PR would be to add `/run/opengl-driver{,32}/share` to `XDG_DATA_DIRS`? Not sure what the right place is for that. Perhaps use `environment.extraInit` to prefix it to the existing value?
