From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: use lua on aarch64
Date: Thu, 16 May 2019 10:49:00 +0000
Message-ID: <61588.rc284648596@nixpkgs.nixlore.dev>
In-Reply-To: <61588.rc284638913@nixpkgs.nixlore.dev>
References: <61588@nixpkgs.nixlore.dev> <61588.rc284638913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61588#discussion_r284648596
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -80,6 +80,7 @@ in
>        "-DGPERF_PRG=${gperf}/bin/gperf"
>      ]
>      ++ optional doCheck "-DBUSTED_PRG=${neovimLuaEnv}/bin/busted"
> +    ++ optional (lua.pname or "" == "lua") "-DPREFER_LUA=ON"

I might move it to lua.passthru as in python
