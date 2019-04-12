From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-screenshot: init at 4.1.8
Date: Fri, 12 Apr 2019 18:31:38 +0000
Message-ID: <59242.rc275018738@nixpkgs.nixlore.dev>
In-Reply-To: <59242.rc274494868@nixpkgs.nixlore.dev>
References: <59242@nixpkgs.nixlore.dev> <59242.rc274494868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59242#discussion_r275018738
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/deepin-screenshot/default.nix b/pkgs/desktops/deepin/deepin-screenshot/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    cmake
> +    pkgconfig
> +    qttools
> +    deepin.setupHook
> +  ];
> +
> +  buildInputs = [
> +    # dde-file-manager

> I'm not sure how this is handled for example in gnome-shell, to make sure folders are opened with nautilus. Is that also just an xdg-open thing?

It's just mime type associations. So the default file manager will be used, and in a deepin environment it would be `dde-file-manager`.

> If that's the case, I'd be inclined to solely rely on xdg-open for deepin-screenshot, and even send the patch upstream (given it should work with xdg-open for them, too) 

I'd say that's reasonable, though there's still room for improvement.

I'll put the patch here for now, and pr it to deepin :+1:
