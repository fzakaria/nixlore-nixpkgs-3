From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbeaver: inits at 4.3.2
Date: Wed, 10 Jan 2018 07:49:08 +0000
Message-ID: <33633.rc160608174@nixpkgs.nixlore.dev>
In-Reply-To: <33633.patch.a4d529d36f43@nixpkgs.nixlore.dev>
References: <33633@nixpkgs.nixlore.dev> <33633.patch.a4d529d36f43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33633#discussion_r160608174
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dbeaver/default.nix b/pkgs/applications/misc/dbeaver/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  src =
> +    if stdenv.system == "x86_64-linux" then

Is this a leftover before setting `meta.platforms`, or is there a specific reason for adding that?
