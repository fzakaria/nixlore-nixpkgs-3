From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systembus-notify: init at 1.0
Date: Fri, 22 May 2020 21:52:54 +0000
Message-ID: <88441.rc429466795@nixpkgs.nixlore.dev>
In-Reply-To: <88441.patch.360aa799618e@nixpkgs.nixlore.dev>
References: <88441@nixpkgs.nixlore.dev> <88441.patch.360aa799618e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88441#discussion_r429466795
X-GitHub-Login: matthewbauer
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

This should go in `$out/etc/xdg/autostart/`
