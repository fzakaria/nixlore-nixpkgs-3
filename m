From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Skaware summer 2018 release
Date: Mon, 03 Sep 2018 08:40:14 +0000
Message-ID: <45970.rc214613813@nixpkgs.nixlore.dev>
In-Reply-To: <45970.patch.d8d02a886eca@nixpkgs.nixlore.dev>
References: <45970@nixpkgs.nixlore.dev> <45970.patch.d8d02a886eca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45970#discussion_r214613813
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/skaware/build-skaware-package.nix b/pkgs/build-support/skaware/build-skaware-package.nix
> @@ -0,0 +1,128 @@
> [...]
> +  '';
> +
> +
> +in stdenv.mkDerivation {
> +  name = "${pname}-${version}";
> +
> +  src = fetchgit {
> +    url = "git://git.skarnet.org/${pname}";

Is there a non git protocol alternative (preferable even https)? The git protocol breaks for some of our users because of proxies and has the disadvantage that trust-on-first-use is not secured by https when updating the checksum.
