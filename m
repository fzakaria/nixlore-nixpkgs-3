From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 01:03:29 +0000
Message-ID: <48637.rc248508404@nixpkgs.nixlore.dev>
In-Reply-To: <48637.r193390471@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.r193390471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248508404
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/update.nix b/pkgs/desktops/elementary/update.nix
> @@ -0,0 +1,20 @@
> [...]
> +  '';
> +
> +  versionFlag = { "release" = "-r"; "master" = "-m"; }.${versionPolicy};
> +
> +in
> +writeScript "update-${repoName}" ''
> +  #!${stdenv.shell}
> +  PATH=${stdenv.lib.makeBinPath [ git jq nix nix-prefetch-scripts coreutils common-updater-scripts gnugrep gnused curl ]}

Move the `PATH` to `updateScript` and you can use just `[ updateScript versionFlag repoName attrPath ]` instead of the `writeScript`, see https://github.com/NixOS/nixpkgs/pull/50977. Note that creating commits will most likely break when running in parallel.
