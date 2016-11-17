From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-plugins/deoplete-go: init at 2016-11-12
Date: Thu, 17 Nov 2016 16:31:11 +0000
Message-ID: <20483.rc88490498@nixpkgs.nixlore.dev>
In-Reply-To: <20483.rc88350126@nixpkgs.nixlore.dev>
References: <20483@nixpkgs.nixlore.dev> <20483.rc88350126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20483#discussion_r88490498
X-GitHub-Login: steveej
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

I don't think so, because I'm bypassing the Makefile
