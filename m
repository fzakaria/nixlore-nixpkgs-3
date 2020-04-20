From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sogo: init at 4.3.2
Date: Mon, 20 Apr 2020 04:49:41 +0000
Message-ID: <79175.rc411090811@nixpkgs.nixlore.dev>
In-Reply-To: <79175.patch.d68171e32759@nixpkgs.nixlore.dev>
References: <79175@nixpkgs.nixlore.dev> <79175.patch.d68171e32759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79175#discussion_r411090811
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sope/default.nix b/pkgs/development/libraries/sope/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  postPatch = ''
> +    # Exclude NIX_ variables
> +    sed -i 's/grep GNUSTEP_/grep ^GNUSTEP_/g' configure
> +  '';
> +
> +  preConfigure = ''
> +    export DESTDIR="$out"

Does it try to install anything outside the nix store?
