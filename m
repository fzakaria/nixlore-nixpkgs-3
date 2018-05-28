From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] celf: init at 2013-07-25
Date: Mon, 28 May 2018 18:46:54 +0000
Message-ID: <41141.rc191258431@nixpkgs.nixlore.dev>
In-Reply-To: <41141.patch.9c069ffb181c@nixpkgs.nixlore.dev>
References: <41141@nixpkgs.nixlore.dev> <41141.patch.9c069ffb181c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41141#discussion_r191258431
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/celf/default.nix b/pkgs/applications/science/logic/celf/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp .heap* $out/bin/
> +    ./.mkexec ${smlnj}/bin/sml $out/bin celf
> +  '';
> +
> +  meta = {

If you write `meta = with stdenv.lib; {` here, you don't have to repeat `stdenv.lib.` 3 times below.
