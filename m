From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: use lua on aarch64
Date: Thu, 16 May 2019 10:39:15 +0000
Message-ID: <61588.rc284645338@nixpkgs.nixlore.dev>
In-Reply-To: <61588.rc284638913@nixpkgs.nixlore.dev>
References: <61588@nixpkgs.nixlore.dev> <61588.rc284638913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61588#discussion_r284645338
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -80,6 +80,7 @@ in
>        "-DGPERF_PRG=${gperf}/bin/gperf"
>      ]
>      ++ optional doCheck "-DBUSTED_PRG=${neovimLuaEnv}/bin/busted"
> +    ++ optional (lua.pname or "" == "lua") "-DPREFER_LUA=ON"

Thanks!  I didn't think of looking in `lua.pkgs` for this attribute.
