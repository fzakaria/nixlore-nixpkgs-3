From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dino: allow newer versions of libsignal-protocol-c
Date: Sat, 09 May 2020 20:44:57 +0000
Message-ID: <87283.rc422543992@nixpkgs.nixlore.dev>
In-Reply-To: <87283.rc422458096@nixpkgs.nixlore.dev>
References: <87283@nixpkgs.nixlore.dev> <87283.rc422458096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87283#discussion_r422543992
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
> @@ -62,6 +62,10 @@ stdenv.mkDerivation rec {
>      librsvg
>    ];
>  
> +  patches = [
> +    ./signal-2.3.3.patch

You can add `includes = [ "plugins/signal-protocol/CMakeLists.txt" ];` or `excludes = [ "plugins/signal-protocol/libsignal-protocol-c" ];` (note that the hash will need to change).
