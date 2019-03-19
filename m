From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-desktop: init at 1.0.4
Date: Tue, 19 Mar 2019 00:50:22 +0000
Message-ID: <57838.rc266695925@nixpkgs.nixlore.dev>
In-Reply-To: <57838.rc266681913@nixpkgs.nixlore.dev>
References: <57838@nixpkgs.nixlore.dev> <57838.rc266681913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57838#discussion_r266695925
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/riot/riot-desktop.nix b/pkgs/applications/networking/instant-messengers/riot/riot-desktop.nix
> @@ -0,0 +1,74 @@
> [...]
> +    cat > "$out/bin/${executableName}" <<EOF
> +    #!${stdenv.shell}
> +    '${electron}/bin/electron' "$out/share/riot/electron" "$@"
> +    EOF
> +    chmod +x "$out/bin/${executableName}"
> +  '';
> +
> +  desktopItem = makeDesktopItem {

> electron-builder

I see, can you link how this file would be generated when using that?
It should be kept in sync if it ever were to change.
