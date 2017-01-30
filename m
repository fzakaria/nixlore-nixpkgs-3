From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: 1.0.26.0 -> 1.0.39.1
Date: Mon, 30 Jan 2017 16:38:30 +0000
Message-ID: <22284.c276113415@nixpkgs.nixlore.dev>
In-Reply-To: <22284@nixpkgs.nixlore.dev>
References: <22284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22284#issuecomment-276113415
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood This patch covers all drivers which are installed to `/run/opengl-driver{,-32}` (just like other runtime drivers currently, like VDPAU/VA-API) -- it just makes `vulkan-icd-loader` to search there for ICD manifests. I have tested it for Intel but it should work the same for nvidia and others.

I meant that in Nix drivers are usually not packaged in multilib fashion, but rather separately for 32-bit and 64-bit. They are then separately installed to `/run/opengl-driver` and `/run/opengl-driver-32`, so one contains purely 64-bit drivers (`pkgs.linuxPackages.nvidia_x11`) and other 32-bit (`pkgsi686Linux.linuxPackages.nvidia_x11`). However from more thought this is a non-issue if 1) absolute paths are used in ICDs and 2) ICDs have different names in 32-bit and 64-bit packages. If both points hold one can just install both packages to his/her profile.

The "patch" is actually those four lines (`NIX_CFLAGS_COMPILE`) so it doesn't need to live anywhere (it's just a redifinition of a macro).

EDIT: To clarify: I was wrong about multilib so my only point is that all the complexity of the patch may be unjustified -- redefining one macro via `NIX_CFLAGS_COMPILE` is much simpler.
