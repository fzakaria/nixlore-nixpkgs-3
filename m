From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-web: make package configurable
Date: Sun, 04 Mar 2018 06:02:03 +0000
Message-ID: <36265.rc172038174@nixpkgs.nixlore.dev>
In-Reply-To: <36265.patch.d8f8253d3f04@nixpkgs.nixlore.dev>
References: <36265@nixpkgs.nixlore.dev> <36265.patch.d8f8253d3f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36265#discussion_r172038174
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/riot/riot-web.nix b/pkgs/applications/networking/instant-messengers/riot/riot-web.nix
> @@ -12,6 +13,7 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>      mkdir -p $out/
>      cp -R . $out/
> +    ${lib.optionalString (config != null) "cp ${configFile} $out/config.json"}

`ln -s` ?
