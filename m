From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorandr: embed path to xrandr
Date: Thu, 22 Feb 2018 09:33:59 +0000
Message-ID: <35314.rc169898469@nixpkgs.nixlore.dev>
In-Reply-To: <35314.patch.e17a222f9485@nixpkgs.nixlore.dev>
References: <35314@nixpkgs.nixlore.dev> <35314.patch.e17a222f9485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35314#discussion_r169898469
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/autorandr/default.nix b/pkgs/tools/misc/autorandr/default.nix
> @@ -2,19 +2,23 @@
> [...]
>  in
>    stdenv.mkDerivation {
>      name = "autorandr-${version}";
>  
>      buildInputs = [ python ];
> -    nativeBuildInputs = [ makeWrapper ];
> +
> +    # no wrapper, as autorandr --batch does os.environ.clear()

Not environ.clear, but it inherits PATH from other processes running in x11 sessions, as I discovered later.
