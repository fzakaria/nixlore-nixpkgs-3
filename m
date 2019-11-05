From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Tue, 05 Nov 2019 18:42:47 +0000
Message-ID: <67576.rc342731079@nixpkgs.nixlore.dev>
In-Reply-To: <67576.patch.79e6d159bf96@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev> <67576.patch.79e6d159bf96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#discussion_r342731079
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -148,21 +178,27 @@ in stdenv.mkDerivation rec {
> [...]
> +    "-Dgtk-doc-app=false"
> +    "-Dxvfb-run=disabled"
> +    "-Dappdata-test=disabled"
> +    "-Dlua=never"
> +    "-Dbug-report-url=https://github.com/NixOS/nixpkgs/issues/new"
> +    "-Dicc-directory=/run/current-system/sw/share/color/icc"
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    "-Djavascript=never"

Comment why we can't use javascript on darwin?
