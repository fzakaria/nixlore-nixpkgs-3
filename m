From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Lua for sile
Date: Thu, 13 Feb 2020 16:00:58 +0000
Message-ID: <78565.rc378954908@nixpkgs.nixlore.dev>
In-Reply-To: <78565.rc377194300@nixpkgs.nixlore.dev>
References: <78565@nixpkgs.nixlore.dev> <78565.rc377194300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78565#discussion_r378954908
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -294,6 +294,9 @@ with super;
>      };
>    });
>  
> +  pulseaudio = super.pulseaudio.override({
> +    nativeBuildInputs = [ pkgs.pulseaudio pkgs.pkg-config ];

seems like the luarocks bump broke some things for me as it stopped building with `Warning: unmatched variable LUA_LIBDIR` (and it used to at least build). The makeFlags should not be necessary as the lua infra should take care of it
