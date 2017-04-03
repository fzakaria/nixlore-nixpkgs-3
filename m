From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nomacs: init at 3.4
Date: Mon, 03 Apr 2017 07:41:47 +0000
Message-ID: <24580.rc109355276@nixpkgs.nixlore.dev>
In-Reply-To: <24580.patch.248b302a61ca@nixpkgs.nixlore.dev>
References: <24580@nixpkgs.nixlore.dev> <24580.patch.248b302a61ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24580#discussion_r109355276
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/nomacs/default.nix b/pkgs/applications/graphics/nomacs/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  version = "3.4";
> +  src = fetchurl {
> +    url = "https://github.com/nomacs/nomacs/archive/${version}.tar.gz";
> +    sha256 = "552eda88aedea48831ce354095e3aad47892b4b5029f424171bedb68271c2a2f";
> +    sha512 = "67a1b57971dc373d5a3be75b7deaff6702893252568eef135903754b2465416a58b40f18f55cf2994c8c3853ae96b82506c1caf26b0e645c20179a9cd81c0d36";

There is no need for having both checksum. Only one checksum is evaluated at the moment.
