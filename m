From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-resolver: fix cpu usage in kres-gc-cache
Date: Thu, 27 Feb 2020 15:30:36 +0000
Message-ID: <81188.rc385187332@nixpkgs.nixlore.dev>
In-Reply-To: <81188.patch.384587f36fb0@nixpkgs.nixlore.dev>
References: <81188@nixpkgs.nixlore.dev> <81188.patch.384587f36fb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81188#discussion_r385187332
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/knot-resolver/default.nix b/pkgs/servers/dns/knot-resolver/default.nix
> @@ -25,6 +25,13 @@ unwrapped = stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" ];
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://gitlab.labs.nic.cz/knot/knot-resolver/commit/e3946fd3.diff";

We still wait for this patch to become upstream before we merge this.
