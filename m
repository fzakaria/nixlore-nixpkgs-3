From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meteor: 1.2.0.1 -> 1.4.2.3
Date: Sun, 05 Mar 2017 11:02:02 +0000
Message-ID: <23383.rc104309939@nixpkgs.nixlore.dev>
In-Reply-To: <23383.patch.9d6d612a6672@nixpkgs.nixlore.dev>
References: <23383@nixpkgs.nixlore.dev> <23383.patch.9d6d612a6672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23383#discussion_r104309939
X-GitHub-Login: matthiasbeyer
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

Why this change?
