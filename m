From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Lua for sile
Date: Thu, 13 Feb 2020 16:03:04 +0000
Message-ID: <78565.rc378956226@nixpkgs.nixlore.dev>
In-Reply-To: <78565.rc377194300@nixpkgs.nixlore.dev>
References: <78565@nixpkgs.nixlore.dev> <78565.rc377194300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78565#discussion_r378956226
X-GitHub-Login: doronbehar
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

Check out my comment here: https://github.com/luarocks/luarocks/issues/1155#issuecomment-585749759 . I've tested compilation of libluv on Nixpkgs with Luarocks 3.2.1 and I still had the same warnings and errors, it's just that they haven't broke the build. Waiting for upstream to respond.
