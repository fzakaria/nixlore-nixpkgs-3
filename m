From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todoist-electron: init at 1.19
Date: Mon, 03 Feb 2020 23:29:12 +0000
Message-ID: <79167.rc374400298@nixpkgs.nixlore.dev>
In-Reply-To: <79167.rc374388100@nixpkgs.nixlore.dev>
References: <79167@nixpkgs.nixlore.dev> <79167.rc374388100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79167#discussion_r374400298
X-GitHub-Login: i077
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

I actually had a problem where Nix would, while it was shrinking the RPATH, remove the library paths for `libpulseaudio` and `udev`, and thus the instance would crash upon startup. I had discussed this in the IRC and [was confused on why they got removed](https://logs.nix.samueldr.com/nixos/2020-02-03#3027834;), and couldn't figure out why Nix wanted to remove those paths.

Using a wrapper to export `LD_LIBRARY_PATH` before execution was the only solution I was given that worked, I couldn't think of another one (aside from putting the whole `libPath` in that wrapper instead).
