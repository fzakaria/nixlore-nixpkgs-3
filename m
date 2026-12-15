From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xterm: wrap UTF and KOI8R scripts properly
Date: Tue, 15 Dec 2026 10:36:36 +0000
Message-ID: <485982.rc4927945255@nixpkgs.nixlore.dev>
In-Reply-To: <485982.rc4924643505@nixpkgs.nixlore.dev>
References: <485982@nixpkgs.nixlore.dev> <485982.rc4924643505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485982#discussion_r4927945255
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
> @@ -56,6 +63,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # for `patchShebangs`
> +    bashNonInteractive
> +    # for patsh
> +    gnused
> +    gawk
> +    xmessage
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [

ah, here too. will push in the evening
