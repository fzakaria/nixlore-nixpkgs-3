From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nginx: use sandboxing mode
Date: Mon, 11 May 2020 13:18:13 +0000
Message-ID: <85567.rc423031860@nixpkgs.nixlore.dev>
In-Reply-To: <85567.rc423029919@nixpkgs.nixlore.dev>
References: <85567@nixpkgs.nixlore.dev> <85567.rc423029919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85567#discussion_r423031860
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -246,6 +267,7 @@ in
>      in {
>        src = ngx_pagespeed;
>        inputs = [ pkgs.zlib pkgs.libuuid ]; # psol deps
> +      allowMemoryWriteExecute = true;

If add `allowMemoryWriteExecute = true;` only `lua` modules
```
building all machine configurations...
error: attribute 'allowMemoryWriteExecute' missing, at .../nixpkgs/nixos/modules/services/web-servers/nginx/default.nix:727:55

```
