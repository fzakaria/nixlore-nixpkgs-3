From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] github-desktop: add GitHub Desktop to NixOS
Date: Tue, 08 Jan 2019 10:53:16 +0000
Message-ID: <53637.rc245953381@nixpkgs.nixlore.dev>
In-Reply-To: <53637.patch.678f590cae19@nixpkgs.nixlore.dev>
References: <53637@nixpkgs.nixlore.dev> <53637.patch.678f590cae19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53637#discussion_r245953381
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/github-desktop/default.nix b/pkgs/applications/version-management/github-desktop/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +    mv $out/usr/share $out/share
> +    mv $out/opt/GitHub\ Desktop $out/libexec
> +    rmdir $out/usr $out/opt
> +
> +    chmod -R g-w $out
> +
> +    # patch the binaries

did you try if adding `autopatchelfHook` to `nativeBuildInputs` works, so you don't need to manually `patchelf` and assemble rpath…
