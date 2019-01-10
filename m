From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] bftools: init at 5.9.2
Date: Thu, 10 Jan 2019 21:11:29 +0000
Message-ID: <53769.rc246922246@nixpkgs.nixlore.dev>
In-Reply-To: <53769.rc246888074@nixpkgs.nixlore.dev>
References: <53769@nixpkgs.nixlore.dev> <53769.rc246888074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53769#discussion_r246922246
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bftools/default.nix b/pkgs/applications/science/biology/bftools/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +        done
> +      '';
> +
> +  buildInputs = [ unzip pkgs.makeWrapper ];
> +
> +  # phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
> +
> +  meta = with stdenv.lib; {

`platforms.all` is good. Your expression will only evaluate where `openjdk` evaluates.
