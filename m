From: "phryneas" <phryneas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs.mosh: refactor
Date: Thu, 07 Jun 2018 15:26:33 +0000
Message-ID: <41375.rc193789499@nixpkgs.nixlore.dev>
In-Reply-To: <41375.rc193724186@nixpkgs.nixlore.dev>
References: <41375@nixpkgs.nixlore.dev> <41375.rc193724186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41375#discussion_r193789499
X-GitHub-Login: phryneas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mosh/default.nix b/pkgs/tools/networking/mosh/default.nix
> @@ -10,15 +11,21 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  configureFlags = [ "--enable-completion" ];
> +  postFixup = lib.optionalString withUtempter ''
> +    wrapProgram $out/bin/mosh-server \
> +      --prefix PATH : "/run/wrappers/bin" \
> +      --suffix PATH : "${libutempter}/lib/utempter"
> +  '';

You're absolutely right, I was thinking way too complicated there. Removed it.
