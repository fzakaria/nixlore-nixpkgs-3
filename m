From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nginx: use sandboxing mode
Date: Mon, 11 May 2020 13:15:06 +0000
Message-ID: <85567.rc423029919@nixpkgs.nixlore.dev>
In-Reply-To: <85567.patch.aa12fb8adb31@nixpkgs.nixlore.dev>
References: <85567@nixpkgs.nixlore.dev> <85567.patch.aa12fb8adb31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85567#discussion_r423029919
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -246,6 +267,7 @@ in
>      in {
>        src = ngx_pagespeed;
>        inputs = [ pkgs.zlib pkgs.libuuid ]; # psol deps
> +      allowMemoryWriteExecute = true;

I think this could default to `false` so it is only enabled in the few cases we need it.
