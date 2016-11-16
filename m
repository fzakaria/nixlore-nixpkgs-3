From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-plugins/deoplete-go: init at 2016-11-12
Date: Wed, 16 Nov 2016 22:52:21 +0000
Message-ID: <20483.rc88350126@nixpkgs.nixlore.dev>
In-Reply-To: <20483.patch.da239706605c@nixpkgs.nixlore.dev>
References: <20483@nixpkgs.nixlore.dev> <20483.patch.da239706605c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20483#discussion_r88350126
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
> @@ -1493,6 +1494,24 @@ rec {
> [...]
> +    src = fetchgit {
> +      url = "git://github.com/zchee/deoplete-go";
> +      rev = "807b5536e7cebd06d0ce7b7d54c021a82774aee2";
> +      sha256 = "1ragxnlzpf17f1wdy512hkz6bd673gzl16f14v78873rcyxpiw53";
> +      fetchSubmodules = true;
> +    };
> +    dependencies = [ "deoplete-nvim" ];
> +    buildInputs = [ python3 ];

Does it probably need gocode here in `propregatedInputs`?
