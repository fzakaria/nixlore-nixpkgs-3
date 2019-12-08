From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotatogram-desktop: init at 1.1.5
Date: Sun, 08 Dec 2019 15:54:30 +0000
Message-ID: <75210.rc355195992@nixpkgs.nixlore.dev>
In-Reply-To: <75210.rc355190233@nixpkgs.nixlore.dev>
References: <75210@nixpkgs.nixlore.dev> <75210.rc355190233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75210#discussion_r355195992
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +  GYP_DEFINES = concatStringsSep "," [
> +    "DESKTOP_APP_DISABLE_CRASH_REPORTS"
> +    "TDESKTOP_DISABLE_AUTOUPDATE"
> +    "TDESKTOP_DISABLE_REGISTER_CUSTOM_SCHEME"
> +    "TDESKTOP_DISABLE_DESKTOP_FILE_GENERATION"
> +  ];
> +
> +  NIX_CFLAGS_COMPILE = [

I cleaned them as much as possible
Compare with https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix#L73
