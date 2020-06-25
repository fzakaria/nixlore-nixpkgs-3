From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: init at 2020.Q2.5
Date: Thu, 25 Jun 2020 11:23:42 +0000
Message-ID: <82305.rc445487418@nixpkgs.nixlore.dev>
In-Reply-To: <82305.patch.3ff2165d4d43@nixpkgs.nixlore.dev>
References: <82305@nixpkgs.nixlore.dev> <82305.patch.3ff2165d4d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82305#discussion_r445487418
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/amdvlk/default.nix b/pkgs/development/libraries/amdvlk/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  # Keep the rpath, otherwise vulkaninfo and vkcube segfault
> +  dontPatchELF = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "AMD Open Source Driver For Vulkan";
> +    homepage = "https://github.com/GPUOpen-Drivers/AMDVLK";
> +    license = licenses.mit;
> +    platforms = platforms.x86_64;

Does this work on other platforms than Linux? If not, then probably:

```suggestion
    platforms = [ "x86_64-linux" ];
```
