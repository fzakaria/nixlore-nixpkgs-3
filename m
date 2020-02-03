From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todoist-electron: init at 1.19
Date: Mon, 03 Feb 2020 22:54:18 +0000
Message-ID: <79167.rc374388100@nixpkgs.nixlore.dev>
In-Reply-To: <79167.patch.00d67e5ac976@nixpkgs.nixlore.dev>
References: <79167@nixpkgs.nixlore.dev> <79167.patch.00d67e5ac976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79167#discussion_r374388100
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/todoist-electron/default.nix b/pkgs/applications/misc/todoist-electron/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    patchelf \
> +      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +      --set-rpath "${libPath}:\$ORIGIN" \
> +      $out/opt/Todoist/todoist
> +
> +    # Hacky workaround for RPATH problems
> +    makeWrapper $out/opt/Todoist/todoist $out/bin/todoist \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libpulseaudio udev ]}

shouldn't be needed with other patchelf  usage, unless another binary is using them.
```suggestion
      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libpulseaudio udev ]}
```
