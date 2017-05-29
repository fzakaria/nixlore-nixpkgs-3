From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: fix RPATH
Date: Mon, 29 May 2017 06:45:40 +0000
Message-ID: <26201.rc118874420@nixpkgs.nixlore.dev>
In-Reply-To: <26201.patch.6798060d8f51@nixpkgs.nixlore.dev>
References: <26201@nixpkgs.nixlore.dev> <26201.patch.6798060d8f51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26201#discussion_r118874420
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -92,6 +92,10 @@ stdenv.mkDerivation rec {
>      for entry in $out/share/applications/*.desktop; do
>        substituteAllInPlace $entry
>      done
> +
> +    for entry in $out/lib/calibre/calibre/plugins/*.so; do

can you add a comment explaining why you're doing this and refer from there to this issue
