From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-db: wrap groff instead of compiling in
Date: Sun, 09 Oct 2016 16:47:48 +0000
Message-ID: <19323.rc82526196@nixpkgs.nixlore.dev>
In-Reply-To: <19323.rc82495588@nixpkgs.nixlore.dev>
References: <19323@nixpkgs.nixlore.dev> <19323.rc82495588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19323#discussion_r82526196
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/man-db/default.nix b/pkgs/tools/misc/man-db/default.nix
> @@ -12,8 +12,7 @@ stdenv.mkDerivation rec {
>    outputMan = "out"; # users will want `man man` to work
>  
>    nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ libpipeline db groff ];
> -  troff="${groff}/bin/groff";
> +  buildInputs = [ libpipeline db groff makeWrapper ];

fix’d
