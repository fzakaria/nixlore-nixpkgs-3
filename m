From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: add vim-sneak, unicode.vim, nvim-hs.vim, far.vim, vim-rsi
Date: Fri, 12 Apr 2019 09:15:28 +0000
Message-ID: <56503.rc274825264@nixpkgs.nixlore.dev>
In-Reply-To: <56503.patch.b8df8f2b537c@nixpkgs.nixlore.dev>
References: <56503@nixpkgs.nixlore.dev> <56503.patch.b8df8f2b537c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56503#discussion_r274825264
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -413,4 +416,26 @@ self: super: {
> [...]
> +      url = http://www.unicode.org/Public/UNIDATA/UnicodeData.txt;
> +      sha256 = "16b0jzvvzarnlxdvs2izd5ia0ipbd87md143dc6lv6xpdqcs75s9";
> +    };
> +    in super.unicode-vim.overrideAttrs(old: {
> +
> +      # redirect to /dev/null else changes terminal color
> +      buildPhase = ''
> +        cp ${unicode-data} autoload/unicode/UnicodeData.txt

Quotes would be nice, although not necessary. Also if we're redirecting to `/dev/null`, we should at least print a status line ("Building unicode cache" or something) to make debugging easier.
