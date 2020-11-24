From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty does not start more
Date: Tue, 24 Nov 2020 19:44:07 +0000
Message-ID: <80936.c733193850@nixpkgs.nixlore.dev>
In-Reply-To: <80936@nixpkgs.nixlore.dev>
References: <80936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80936#issuecomment-733193850
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating to latest `release-20.09` (fd2044d846b590328b8995fd490258bfea3bf468), the error has now changed for me. I now get:
```
❯ glxinfo
name of display: localhost:10.0
X Error of failed request:  BadValue (integer parameter out of range for operation)
  Major opcode of failed request:  154 (GLX)
  Minor opcode of failed request:  24 (X_GLXCreateNewContext)
  Value in failed request:  0x0
  Serial number of failed request:  41
  Current serial number in output stream:  42
```

The Julia code similarly gives:
```
julia> using GLFW
julia> window = GLFW.CreateWindow(640, 480, "GLFW.jl")
ERROR: GLFWError (VERSION_UNAVAILABLE): GLX: Failed to create context: BadValue
```


Edit: happy to report that this succeeds when in front of the desktop! There appear to be two problems:

1. I get the BadValue error when attempting to run OpenGL over X11 forwarding. This may be NVIDIA specific.

2. When using a `nix-shell`, I get the `No GLXFBConfigs` error. This is easily addressible by adding following line to shell.nix:
`LD_LIBRARY_PATH="/run/opengl-driver/lib:/run/opengl-driver-32/lib";";`
