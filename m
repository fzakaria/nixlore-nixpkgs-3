From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_[20.03]_inkscape:_0.92.4_=E2=86=92_0.92.5?=
Date: Wed, 13 May 2020 03:19:20 +0000
Message-ID: <86952.rc424150403@nixpkgs.nixlore.dev>
In-Reply-To: <86952.patch.2a463129e0bf@nixpkgs.nixlore.dev>
References: <86952@nixpkgs.nixlore.dev> <86952.patch.2a463129e0bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86952#discussion_r424150403
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -82,9 +120,10 @@ stdenv.mkDerivation rec {
> [...]
>  
>    meta = with stdenv.lib; {
> -    license = "GPL";
> -    homepage = https://www.inkscape.org;
>      description = "Vector graphics editor";
> +    homepage = "https://www.inkscape.org";
> +    license = licenses.gpl3Plus;
> +    maintainers = [ maintainers.jtojnar ];

Could you please not backport the maintainers change? I am explicitly not maintaining software on stable releases: https://github.com/NixOS/nixpkgs/commit/986799d95f56b8c511bb33eae12e9337b40d1b8e
