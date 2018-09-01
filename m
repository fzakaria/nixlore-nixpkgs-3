From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: Add desktop item
Date: Sat, 01 Sep 2018 08:39:39 +0000
Message-ID: <45853.rc214508290@nixpkgs.nixlore.dev>
In-Reply-To: <45853.patch.6d28393eb146@nixpkgs.nixlore.dev>
References: <45853@nixpkgs.nixlore.dev> <45853.patch.6d28393eb146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45853#discussion_r214508290
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
> @@ -110,7 +111,20 @@ let
> [...]
> +    desktopItem = makeDesktopItem rec {
> +      name = drvName;
> +      exec = pname;
> +      icon = drvName;
> +      desktopName = "Android Studio";
> +      comment = "The official Android IDE";
> +      categories = "Development;IDE;";
> +    };

Setting `startupNotify = true;` and `extraEntries="StartupWMClass=jetbrains-studio";` might be helpful as well.
