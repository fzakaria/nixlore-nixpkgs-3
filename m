From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update Vulkan packages
Date: Sun, 17 Mar 2019 16:34:46 +0000
Message-ID: <55959.c473682248@nixpkgs.nixlore.dev>
In-Reply-To: <55959@nixpkgs.nixlore.dev>
References: <55959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55959#issuecomment-473682248
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the glslang expression looks like:
```nix
{ spirv-headers, ... }:
let spirv-headers = spirv-headers.overrideAttrs (...);
...
```
then a caller cannot usefully do
```nix
glslang.override { spirv-headers = spirv-headers.overrideAttrs (...); }
```
because the override will be clobbered inside glslang's expression. Unfortunately, the stable version of spirv-\*, the versions of spirv-\* used by the stable version of glslang itself, and the versions of spirv-\* used with glslang by packages that depend on glslang are all different.
