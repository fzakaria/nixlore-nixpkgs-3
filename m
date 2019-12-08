From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotatogram-desktop: init at 1.1.5
Date: Sun, 08 Dec 2019 15:14:41 +0000
Message-ID: <75210.rc355193265@nixpkgs.nixlore.dev>
In-Reply-To: <75210.rc355190072@nixpkgs.nixlore.dev>
References: <75210@nixpkgs.nixlore.dev> <75210.rc355190072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75210#discussion_r355193265
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +    sha256 = "1mzfvcgj42r05k27423hbkvgg0gjrm3xv9hvadfqaq1ys46bpqi0";
> +  };
> +
> +  patches = [
> +    ./tdesktop.patch
> +    "${archPatches}/no-gtk2.patch"
> +    ./Use-system-wide-font.patch
> +    animatedStickersPatch

animatedStickersPatch is a fix for animated stickers. In k1.1.1 (and tdesktop v1.9.1) there is a bug with flickering stickers
