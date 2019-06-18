From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: init at 2019.5
Date: Tue, 18 Jun 2019 20:53:37 +0000
Message-ID: <63420.rc295023271@nixpkgs.nixlore.dev>
In-Reply-To: <63420.r251308863@nixpkgs.nixlore.dev>
References: <63420@nixpkgs.nixlore.dev> <63420.r251308863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63420#discussion_r295023271
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mullvad/default.nix b/pkgs/applications/networking/mullvad/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +       --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +       --set-rpath $rpath $out/share/mullvad/mullvad-vpn
> +
> +    librarypath="${stdenv.lib.makeLibraryPath deps}:$libdir"
> +
> +    wrapProgram $out/share/mullvad/mullvad-vpn \
> +        --prefix LD_LIBRARY_PATH : "$librarypath" \
> +        --prefix PATH

```suggestion
```
