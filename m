From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-network-utils: init at 0.1.2
Date: Fri, 05 Apr 2019 22:43:10 +0000
Message-ID: <59038.rc272763609@nixpkgs.nixlore.dev>
In-Reply-To: <59038.rc272746286@nixpkgs.nixlore.dev>
References: <59038@nixpkgs.nixlore.dev> <59038.rc272746286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59038#discussion_r272763609
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/dde-network-utils/default.nix b/pkgs/desktops/deepin/dde-network-utils/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  postPatch = ''
> +    searchHardCodedPaths  # for debugging
> +    patchShebangs translate_generation.sh
> +    fixPath ${proxychains} /usr/bin/proxychains4 networkworker.cpp
> +  '';
> +
> +  postFixup = ''
> +    searchHardCodedPaths $out  # for debugging

Sounds good to me. Probably would be something you'd want to check on each on update.
