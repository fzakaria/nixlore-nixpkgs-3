From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-screenshot: init at 4.1.8
Date: Fri, 12 Apr 2019 20:40:56 +0000
Message-ID: <59242.rc275057281@nixpkgs.nixlore.dev>
In-Reply-To: <59242.rc274494868@nixpkgs.nixlore.dev>
References: <59242@nixpkgs.nixlore.dev> <59242.rc274494868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59242#discussion_r275057281
X-GitHub-Login: romildo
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

From the commit message:

```
deepin.deepin-screenshot: only use xdg-open

This doesn't hardcode or put it into PATH
as I wasn't sure what romildo would have preferred.
```

To have `xdg-open` in PATH is it enough to add it to the `buildInputs` list, or some sort of wrapping is also needed? If not needed, that is the easier choice, in my opinion.
