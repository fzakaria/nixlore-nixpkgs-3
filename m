From: "parthy" <parthy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] edk2: Support build on macOS
Date: Mon, 20 Apr 2020 11:33:35 +0000
Message-ID: <85603.rc411305039@nixpkgs.nixlore.dev>
In-Reply-To: <85603.rc411294972@nixpkgs.nixlore.dev>
References: <85603@nixpkgs.nixlore.dev> <85603.rc411294972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85603#discussion_r411305039
X-GitHub-Login: parthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
> @@ -17,9 +17,13 @@ let
>      throw "Unsupported architecture";
>  
>    version = lib.getVersion edk2;
> +  buildType = if stdenv.isDarwin then

I removed this argument as suggested below.
