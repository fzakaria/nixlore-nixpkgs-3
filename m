From: "sorpaas" <sorpaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meteor: 1.2.0.1 -> 1.4.2.3
Date: Sun, 05 Mar 2017 14:21:32 +0000
Message-ID: <23383.rc104313839@nixpkgs.nixlore.dev>
In-Reply-To: <23383.rc104309939@nixpkgs.nixlore.dev>
References: <23383@nixpkgs.nixlore.dev> <23383.rc104309939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23383#discussion_r104313839
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/meteor/default.nix b/pkgs/servers/meteor/default.nix
> @@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
>      for p in $(find $out/packages -name '*.node'); do
>        patchelf \
>          --set-rpath "$(patchelf --print-rpath $p):${stdenv.cc.cc.lib}/lib" \
> -        $p
> +        $p || true

Several binaries in the new meteor tar are not patch-able. I add this so those failed binaries get ignored and the build passes.
