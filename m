From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Khronos Vulkan Samples not running
Date: Fri, 24 Apr 2020 11:57:06 +0000
Message-ID: <85817.c618966876@nixpkgs.nixlore.dev>
In-Reply-To: <85817@nixpkgs.nixlore.dev>
References: <85817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85817#issuecomment-618966876
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I am posting one last update since I figured out what was wrong.
I am also tagging the `vulkan-loader` package maintainer @Ralith, since I am not sure if this is intended to work like this.

So, `volk` opens a vulkan loader with `dlopen` in this line:
```c
void* module = dlopen("libvulkan.so", RTLD_NOW | RTLD_LOCAL);
```
but since the `libvulkan.so` file it is looking for is not included in `dlopen`'s (or `ld`'s) search path it fails.

I first got around this by replacing said line with:
```c
void* module = dlopen("/nix/store/xxxx-vulkan-loader-1.2.131.2/lib/libvulkan.so", RTLD_NOW | RTLD_LOCAL);
```But that is a little bit too hacky in my opinion, and if the nix store path changes or disappears, it'll break the program again. so I tried editing my `default.nix` to this:
```nix
with import <nixpkgs> {};
stdenv.mkDerivation rec {
        name = "Vulkan-Samples";
        buildInputs = [
                pkgs.gcc
                pkgs.cmake
                pkgs.mesa
                pkgs.vulkan-headers
                pkgs.vulkan-loader
                pkgs.vulkan-tools
                pkgs.vulkan-validation-layers
                pkgs.glfw
                pkgs.glm
                pkgs.libGLU
                pkgs.python3
                pkgs.xorg.libX11
                pkgs.xorg.libXcursor
                pkgs.xorg.libXrandr
                pkgs.xorg.libXinerama
                pkgs.xorg.libXi
                pkgs.xorg.libXext
                pkgs.xorg.libXrender
                pkgs.xorg.libXxf86vm
                pkgs.xorg.libXdmcp
                pkgs.xorg.libXau
                pkgs.xorg.libxcb
                pkgs.gnutls
                pkgs.xorg.libpthreadstubs
                pkgs.llvm_10
                pkgs.clang_10
                pkgs.pkg-config
        ];
        
        LD_LIBRARY_PATH="${pkgs.vulkan-loader}/lib";

        shellHook = "echo ${pkgs.vulkan-loader}";
}
```
I know there probably is a bunch of packages in there right now I do not actually need but those are worries for another time.
The important line here is `LD_LIBRARY_PATH="${pkgs.vulkan-loader}/lib";`.
When changing to a shell with this `default.nix` the program builds and runs without any errors or warnings.

Running the hello_triangle sample produces the correct triangle this time :D.
![Screenshot from 2020-04-24 13-40-28](https://user-images.githubusercontent.com/5932804/80209586-a270a700-8632-11ea-97d3-a232a68fcaca.png)

Now I am wondering if this is the correct way to dynamically link with `vulkan-loader` or if there is an option that I did not see.
