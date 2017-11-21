From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Tue, 21 Nov 2017 12:34:08 +0000
Message-ID: <30882.rc152261434@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#discussion_r152261434
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/man-db/default.nix b/pkgs/tools/misc/man-db/default.nix
> @@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
>    outputs = [ "out" "doc" ];
>    outputMan = "out"; # users will want `man man` to work
>  
> -  nativeBuildInputs = [ pkgconfig makeWrapper ];
> -  buildInputs = [ libpipeline db groff ];
> +  nativeBuildInputs = [ pkgconfig makeWrapper groff ];

This is not correct, man needs groff at runtime. Maybe it needs to be both.
