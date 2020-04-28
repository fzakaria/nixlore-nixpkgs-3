From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP lbry: init at 0.44.0
Date: Tue, 28 Apr 2020 21:26:13 +0000
Message-ID: <85769.rc416933255@nixpkgs.nixlore.dev>
In-Reply-To: <85769.patch.ced2b285a5be@nixpkgs.nixlore.dev>
References: <85769@nixpkgs.nixlore.dev> <85769.patch.ced2b285a5be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85769#discussion_r416933255
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/lbry/default.nix b/pkgs/applications/video/lbry/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv usr/share $out/share
> +    mv opt/LBRY $out/LBRY
> +    makeWrapper $out/LBRY/lbry $out/bin/lbry \
> +      --prefix LD_LIBRARY_PATH : ${libpulseaudio}/lib:${pulseaudio}/lib
> +  '';
> +}

I know it's WIP, but needs meta section. Don't forget to follow https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md
