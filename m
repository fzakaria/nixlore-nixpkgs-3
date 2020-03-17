From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] engelsystem: init at 3.1.0
Date: Tue, 17 Mar 2020 10:07:29 +0000
Message-ID: <82753.rc393567492@nixpkgs.nixlore.dev>
In-Reply-To: <82753.rc393515201@nixpkgs.nixlore.dev>
References: <82753@nixpkgs.nixlore.dev> <82753.rc393515201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82753#discussion_r393567492
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/engelsystem/default.nix b/pkgs/servers/web-apps/engelsystem/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    ln -sf /etc/engelsystem/config.php ./config/config.php
> +    ln -sf /var/lib/engelsystem/ ./storage
> +
> +    mkdir -p $out/share/engelsystem
> +    mkdir -p $out/bin
> +    cp -r . $out/share/engelsystem
> +
> +    ln -s "$out/share/engelsystem/bin/migrate" "$out/bin/migrate"

applied, thanks
