From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.moderngl: init at 5.5.0
Date: Fri, 08 Feb 2019 13:03:19 +0000
Message-ID: <54737.rc255065367@nixpkgs.nixlore.dev>
In-Reply-To: <54737.rc254668821@nixpkgs.nixlore.dev>
References: <54737@nixpkgs.nixlore.dev> <54737.rc254668821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54737#discussion_r255065367
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/moderngl/default.nix b/pkgs/development/python-modules/moderngl/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0x8xblc3zybp7jw9cscpm4r5pmmilj9l4yi1rkxyf0y80kchlxq4";
> +  };
> +
> +  disabled = !isPy3k;
> +
> +  buildInputs = [ libGLU_combined libX11 ];

Tried a build without `libX11` and it crashed with:
```In file included from src/GLContext.cpp:561:0:
/nix/store/34kliyybc28hydrxv4f7l0h9p6wm6dhp-libGLU-combined/include/GL/glx.h:30:10: fatal error: X11/Xlib.h: No such file or directory
 #include <X11/Xlib.h>
          ^~~~~~~~~~~~
compilation terminated.
error: command 'gcc' failed with exit status 1
```
