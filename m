From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ledger-live-desktop: init at 1.12.0
Date: Sat, 03 Aug 2019 13:51:04 +0000
Message-ID: <62753.rc310352272@nixpkgs.nixlore.dev>
In-Reply-To: <62753.patch.cbf9b5df75d6@nixpkgs.nixlore.dev>
References: <62753@nixpkgs.nixlore.dev> <62753.patch.cbf9b5df75d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62753#discussion_r310352272
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/ledger-live-desktop/default.nix b/pkgs/applications/altcoins/ledger-live-desktop/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,share}
> +    cp $src $out/share/${pname}
> +    echo "#!${runtimeShell}" > $out/bin/${pname}
> +    echo "${appimage-run}/bin/appimage-run $out/share/${pname}" >> $out/bin/${pname}
> +    chmod +x $out/bin/${pname} $out/share/${pname}

This is something `makeWrapper` is a good fit for, as an example: https://github.com/NixOS/nixpkgs/blob/92a047a6c4d46a222e9c323ea85882d0a7a13af8/pkgs/applications/science/logic/tlaplus/default.nix#L23-L24
