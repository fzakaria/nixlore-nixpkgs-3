From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xterm: wrap UTF and KOI8R scripts properly
Date: Tue, 15 Dec 2026 05:08:48 +0000
Message-ID: <485982.rc4924562375@nixpkgs.nixlore.dev>
In-Reply-To: <485982.rc4921768569@nixpkgs.nixlore.dev>
References: <485982@nixpkgs.nixlore.dev> <485982.rc4921768569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485982#discussion_r4924562375
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
> @@ -42,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
>      makeWrapper
>      pkg-config
>      fontconfig
> +    patsh

not perfect - can't look inside strings passed to `sh -c` or `eval` - hence `substituteInPlace`
