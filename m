From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtf: No longer use vendored dependencies
Date: Fri, 06 Sep 2019 08:33:20 +0000
Message-ID: <68189.rc321630842@nixpkgs.nixlore.dev>
In-Reply-To: <68189.patch.7ee4516a7e1f@nixpkgs.nixlore.dev>
References: <68189@nixpkgs.nixlore.dev> <68189.patch.7ee4516a7e1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68189#discussion_r321630842
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wtf/default.nix b/pkgs/applications/misc/wtf/default.nix
> @@ -9,28 +9,23 @@ buildGoModule rec {
>    pname = "wtf";
>    version = "0.21.0";
>  
> +  overrideModAttrs = _oldAttrs : _oldAttrs // {
> +    preBuild = ''export GOPROXY="https://gocenter.io"'';

Should we have this for all packages?
