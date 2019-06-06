From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qtikz: unstable-20161122 -> 0.12
Date: Thu, 06 Jun 2019 08:45:40 +0000
Message-ID: <62733.rc291078843@nixpkgs.nixlore.dev>
In-Reply-To: <62733.patch.3277a77ebb86@nixpkgs.nixlore.dev>
References: <62733@nixpkgs.nixlore.dev> <62733.patch.3277a77ebb86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62733#discussion_r291078843
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ktikz/default.nix b/pkgs/applications/graphics/ktikz/default.nix
> @@ -30,10 +29,12 @@ stdenv.mkDerivation rec {
> [...]
> -  patches = [ (fetchurl {
> -    url = "https://github.com/fhackenberger/ktikz/commit/972685a406517bb85eb561f2c8e26f029eacd7db.patch";
> -    sha256 = "16jwsl18marfw5m888vwxdd1h7cqa37rkfqgirzdliacb1cr4f58";
> -  })];
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/fhackenberger/ktikz/commit/972685a406517bb85eb561f2c8e26f029eacd7db.patch";
> +      sha256 = "16jwsl18marfw5m888vwxdd1h7cqa37rkfqgirzdliacb1cr4f58";

You will also need to update the hash, since the file is a different fixed output derivation now.
