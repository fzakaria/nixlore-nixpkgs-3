From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nelua: use lua55Packages.luacheck
Date: Mon, 21 Dec 2026 18:41:46 +0000
Message-ID: <602095.rc5006167904@nixpkgs.nixlore.dev>
In-Reply-To: <602095.patch.ea87292f2b20@nixpkgs.nixlore.dev>
References: <602095@nixpkgs.nixlore.dev> <602095.patch.ea87292f2b20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602095#discussion_r5006167904
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nelua/package.nix b/pkgs/by-name/ne/nelua/package.nix
> @@ -25,10 +26,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    makeFlags = [ "PREFIX=$(out)" ];
>  
> -  nativeCheckInputs = [ lua52Packages.luacheck ];
> +  nativeCheckInputs = [ lua55Packages.luacheck ];
>  
>    doCheck = true;
>  
> +  nativeInstallCheckInputs = [ versionCheckHook ];

@teto adding the hook, as requested upstream.
