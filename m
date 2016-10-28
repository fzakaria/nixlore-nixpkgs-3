From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vulkan / amdgpu-pro update
Date: Fri, 28 Oct 2016 01:05:34 +0000
Message-ID: <19936.c256811406@nixpkgs.nixlore.dev>
In-Reply-To: <19936@nixpkgs.nixlore.dev>
References: <19936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19936#issuecomment-256811406
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood That will break if you upgrade your kernel module to a version with a different interface. Compare https://github.com/NixOS/nixpkgs/pull/19918 which installs the ICD in the correct location. `/run/opengl-driver` is _not_ in `XDG_DATA_DIRS`, and so must be compiled into the loader. It's conceivable that ICDs might come with layers that interact with the ICD's internals or the kernel, so looking for layers and so forth there too might also be prudent.
