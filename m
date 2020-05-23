From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systembus-notify: init at 1.0
Date: Sat, 23 May 2020 03:42:48 +0000
Message-ID: <88441.rc429510697@nixpkgs.nixlore.dev>
In-Reply-To: <88441.rc429466795@nixpkgs.nixlore.dev>
References: <88441@nixpkgs.nixlore.dev> <88441.rc429466795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88441#discussion_r429510697
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/systembus-notify/default.nix b/pkgs/applications/misc/systembus-notify/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  buildInputs = [ systemd ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 systembus-notify -t $out/bin
> +    install -Dm644 systembus-notify.desktop -t $out/share/applications

If so, is there any way to disable it manually?
And I'm not sure whether `$out/etc/xdg/autostart` will work for user installation through `nix-env -i`.
