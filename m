From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcetrail: init at 2018.3.55
Date: Fri, 02 Nov 2018 15:40:56 +0000
Message-ID: <47594.rc230418659@nixpkgs.nixlore.dev>
In-Reply-To: <47594.patch.444ce2dbdf99@nixpkgs.nixlore.dev>
References: <47594@nixpkgs.nixlore.dev> <47594.patch.444ce2dbdf99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47594#discussion_r230418659
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sourcetrail/default.nix b/pkgs/development/tools/sourcetrail/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "sourcetrail-${version}";
> +  version = "2018.3.55";
> +
> +  src = fetchurl {
> +    name = "sourtrail.tar.gz";
> +    url = "https://www.sourcetrail.com/downloads/${version}/linux/64bit";

This should be the 64-bit version. jdk is also 64-bit of course.
