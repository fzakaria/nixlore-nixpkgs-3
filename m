From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 20:48:16 +0000
Message-ID: <48637.rc248834866@nixpkgs.nixlore.dev>
In-Reply-To: <48637.rc248508404@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.rc248508404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248834866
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

Could you do this as well, it will save us needing to have a separate update derivation for every package.
