From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fltrator : init at 2.3
Date: Fri, 14 Dec 2018 11:27:43 +0000
Message-ID: <52021.rc241724366@nixpkgs.nixlore.dev>
In-Reply-To: <52021.rc241721583@nixpkgs.nixlore.dev>
References: <52021@nixpkgs.nixlore.dev> <52021.rc241721583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52021#discussion_r241724366
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fltrator/default.nix b/pkgs/games/fltrator/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  buildInputs = [ fltk unzip which libjpeg ];
> +
> +  unpackPhase = ''
> +  unzip $src
> +  '';
> +
> +  configurePhase = ''

You should not just override phases – they are expected to do much more than you are doing here – use `preConfigure`, or better `postPatch` for the substitutions.
