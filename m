From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs.mosh: refactor
Date: Thu, 07 Jun 2018 12:15:22 +0000
Message-ID: <41375.rc193724186@nixpkgs.nixlore.dev>
In-Reply-To: <41375.patch.7c34c28cfaac@nixpkgs.nixlore.dev>
References: <41375@nixpkgs.nixlore.dev> <41375.patch.7c34c28cfaac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41375#discussion_r193724186
X-GitHub-Login: xeji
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

This `wrapProgram` doesn't make much sense to me, I think it can be deleted: 
On NixOS systems, `/run/wrappers/bin` is already in `PATH`.
On non-NixOS systems, putting `${libutempter}/bin/utempter` in `PATH` is useless because it's in the nix store and lacks the privileges (setgid). In this case the user must manually copy the helper program to a location in PATH but outside the nix store, and set ownership and permissions accordingly. We cannot automate this.
