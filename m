From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] inkscape: 0.92.5 -> 1.0
Date: Tue, 14 Apr 2020 09:54:09 +0000
Message-ID: <85169.rc408011984@nixpkgs.nixlore.dev>
In-Reply-To: <85169.rc407997513@nixpkgs.nixlore.dev>
References: <85169@nixpkgs.nixlore.dev> <85169.rc407997513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85169#discussion_r408011984
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -119,6 +129,8 @@ stdenv.mkDerivation rec {
>      install_name_tool -change $out/lib/libinkscape_base.dylib $out/lib/inkscape/libinkscape_base.dylib $out/bin/inkview
>    '';
>  
> +  ninjaFlags = [ "-v" ]; # make ninja verbose

I think the default verbosity should be sufficient. If we want this, we should consider doing it globally in ninja setup hook.
