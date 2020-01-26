From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotatogram-desktop: init at 1.1.5
Date: Sun, 26 Jan 2020 18:58:23 +0000
Message-ID: <75210.rc371021739@nixpkgs.nixlore.dev>
In-Reply-To: <75210.rc371018648@nixpkgs.nixlore.dev>
References: <75210@nixpkgs.nixlore.dev> <75210.rc371018648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75210#discussion_r371021739
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace Telegram/lib_spellcheck/spellcheck/platform/linux/linux_enchant.cpp \
> +      --replace '"libenchant-2.so.2"' '"${enchant}/lib/libenchant-2.so.2"'
> +  '';
> +
> +  nativeBuildInputs = [ pkgconfig python3 cmake ninja ];

fixed
