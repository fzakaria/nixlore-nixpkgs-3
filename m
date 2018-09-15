From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Vulkan updates
Date: Sat, 15 Sep 2018 23:44:08 +0000
Message-ID: <42638.rc217898353@nixpkgs.nixlore.dev>
In-Reply-To: <42638.rc217898234@nixpkgs.nixlore.dev>
References: <42638@nixpkgs.nixlore.dev> <42638.rc217898234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42638#discussion_r217898353
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vulkan-loader/default.nix b/pkgs/development/libraries/vulkan-loader/default.nix
> @@ -1,65 +1,31 @@
> [...]
> -    cp demos/*.spv demos/*.ppm $demos/share/vulkan-demos
> -    mkdir -p $demos/bin
> -    find demos -type f -executable -not -name vulkaninfo -exec cp -v {} $demos/bin \;
> -    for p in cube cubepp; do
> -      wrapProgram $demos/bin/$p --run "cd $demos/share/vulkan-demos"
> -    done
> +  postInstall = ''
> +    cp -r "${vulkan-headers}/include" "$dev"

Ah I see, thanks, asking because I'm trying to reproduce https://github.com/NixOS/nixpkgs/issues/39149
