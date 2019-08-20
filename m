From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] syncthingtray: init at 0.9.1
Date: Tue, 20 Aug 2019 17:03:34 +0000
Message-ID: <65480.rc315802086@nixpkgs.nixlore.dev>
In-Reply-To: <65480.patch.6484a7339b06@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev> <65480.patch.6484a7339b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480#discussion_r315802086
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake qttools ];
> +
> +  cmakeFlags = lib.optionals (enablePlasmoidSupport == false) ["-DNO_PLASMOID=ON"]
> +    ++ lib.optionals (enableKioPluginSupport == false) ["-DNO_FILE_ITEM_ACTION_PLUGIN=ON"]
> +    ++ lib.optionals systemdSupport ["-DSYSTEMD_SUPPORT=ON"]
> +  ;
> +  # Without this hook, `make install` fails since it tries to write to ${qtbase.out}/lib/qt-<version>/...

I think we should bother the author in this case. When `make install` just ignores the prefix and tries to put files in the system qt directory unconditionally, that looks like a bug. We can merge this workaround anyway, but I'd prefer it if you at least open an issue upstream and link to it in the comment.
