From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: fix darwin build
Date: Fri, 21 Jun 2019 22:54:34 +0000
Message-ID: <63627.rc296415844@nixpkgs.nixlore.dev>
In-Reply-To: <63627.patch.2962730b88aa@nixpkgs.nixlore.dev>
References: <63627@nixpkgs.nixlore.dev> <63627.patch.2962730b88aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63627#discussion_r296415844
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/legacy/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/legacy/gstreamer/default.nix
> @@ -16,6 +16,7 @@ stdenv.mkDerivation rec {
>    outputs = [ "out" "dev" ];
>  
>    nativeBuildInputs = [ autoreconfHook flex perl pkgconfig libintl bison2 glib ];
> +  buildInputs = stdenv.lib.optional stdenv.isDarwin libunwind;

Is this intentional, or just a result of confusion of `gst_all_1.gstreamer` with `gstreamer`?
