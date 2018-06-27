From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcv-rack: Init at 0.6.2b
Date: Wed, 27 Jun 2018 22:39:50 +0000
Message-ID: <42679.c400852126@nixpkgs.nixlore.dev>
In-Reply-To: <42679@nixpkgs.nixlore.dev>
References: <42679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42679#issuecomment-400852126
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Edit:**

I only get the errors below when building in a nix-shell, i.e. without sandboxing. I guess it picks up an incompatible library. Let me know if you read this and have an idea how to fix that issue for non-sandboxed builds.

As the binary cache afaik builds with sandboxing, this shouldn't be a problem for users installing the package later on.

I leave this up for further reference.

-----

When building against the nix master branch I get an error when I execute the Rack executable.

On my system with the nvidia driver:

```
./Rack: symbol lookup error: /nix/store/yck3b43w1xg7v7pg9cx3ycms5hgxc7sv-libGL-1.0.0/lib/libGL.so.1: undefined symbol: __GLXGL_CORE_FUNCTION
```

On my system using the intel driver a get a more arcane error with an error dialog

![2018-07-16-141745_564x174_scrot](https://user-images.githubusercontent.com/100848/42758227-195748e4-8903-11e8-8b1f-1776da77dd30.png)

and

`
[0.007 warn src/window.cpp:304] GLFW error 65542: GLX: No GLXFBConfigs returned
[0.007 warn src/window.cpp:304] GLFW error 65545: GLX: Failed to find a suitable GLXFBConfig
`

It seems that there is an incompatibility between the gl lib and/or the driver on master and nixos-18.03. I'm not sure though if this is just a result of using a more recent version of glfw in this derivation, or whether it also happens with other packages.
