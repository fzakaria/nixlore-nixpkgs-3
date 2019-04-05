From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-network-utils: init at 0.1.2
Date: Fri, 05 Apr 2019 21:16:32 +0000
Message-ID: <59038.rc272746533@nixpkgs.nixlore.dev>
In-Reply-To: <59038.rc272746286@nixpkgs.nixlore.dev>
References: <59038@nixpkgs.nixlore.dev> <59038.rc272746286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59038#discussion_r272746533
X-GitHub-Login: romildo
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

Is that ok?
