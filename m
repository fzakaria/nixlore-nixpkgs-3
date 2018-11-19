From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add traverso: init at 0.49.5
Date: Mon, 19 Nov 2018 23:00:18 +0000
Message-ID: <50747.rc234814417@nixpkgs.nixlore.dev>
In-Reply-To: <50747.r176537639@nixpkgs.nixlore.dev>
References: <50747@nixpkgs.nixlore.dev> <50747.r176537639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50747#discussion_r234814417
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/WavePack/default.nix b/pkgs/development/libraries/WavePack/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, autoreconfHook, fetchgit }:
> +stdenv.mkDerivation rec {
> +  name = "WavePack-${version}";

```suggestion
  name = "wavpack-${version}";
```

No 'e' in upstream name and no caps as per manual guidelines:
https://nixos.org/nixpkgs/manual/#sec-package-naming

Also correct the name of the top directory
