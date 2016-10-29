From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vulkan / amdgpu-pro update
Date: Sat, 29 Oct 2016 11:46:49 +0000
Message-ID: <19936.c257087147@nixpkgs.nixlore.dev>
In-Reply-To: <19936@nixpkgs.nixlore.dev>
References: <19936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19936#issuecomment-257087147
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/run/opengl-driver{,-32}` seems unlikely to go away anytime soon, even if we deploy glvnd (which isn't supported by fglrx nor amdgpu now and may have nontrivial performance impact). For example, vdpau and vaapi most likely need it to locate some libs, via `mesa_noglu.driverLink` path.
