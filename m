From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotatogram-desktop: init at 1.1.5
Date: Fri, 13 Dec 2019 15:15:21 +0000
Message-ID: <75210.rc357692270@nixpkgs.nixlore.dev>
In-Reply-To: <75210.patch.b00cb91c9886@nixpkgs.nixlore.dev>
References: <75210@nixpkgs.nixlore.dev> <75210.patch.b00cb91c9886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75210#discussion_r357692270
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
> @@ -0,0 +1,155 @@
> [...]
> +    sed -i $out/bin/kotatogram-desktop \
> +      -e "s,'XDG-RUNTIME-DIR',\"\''${XDG_RUNTIME_DIR:-/run/user/\$(id --user)}\","
> +  '';
> +
> +  meta = {
> +    description = "Kotatogram – experimental Telegram Desktop fork";
> +    longDescription = ''
> +      Unofficial desktop client for the Telegram messenger, based on Telegram Desktop.

Would be helpful for users to add something like this:
> It contains some useful (or purely cosmetic) features, but they could be unstable. A detailed list is available here: https://kotatogram.github.io/changes
