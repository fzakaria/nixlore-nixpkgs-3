From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Couchpotato: init at 3.0.1 + couchpotato module
Date: Sun, 15 Jan 2017 15:49:37 +0000
Message-ID: <21907.rc96140571@nixpkgs.nixlore.dev>
In-Reply-To: <21907.rc96140552@nixpkgs.nixlore.dev>
References: <21907@nixpkgs.nixlore.dev> <21907.rc96140552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21907#discussion_r96140571
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1178,6 +1178,45 @@ in {
> [...]
> +    disabled = isPy3k;
> +
> +    src = pkgs.fetchurl {
> +      url = "https://github.com/CouchPotato/CouchPotatoServer/archive/build/${version}.tar.gz";
> +      sha256 = "1xwjis3ijh1rff32mpdsphmsclf0lkpd3phpgxkccrigq1m9r3zh";
> +    };
> +
> +    phases = [ "unpackPhase" "patchPhase" "installPhase" "postInstall" ];

you might want to pass `format = "other";`. That gives you a `buildPythonPackage` for non-setuptools installations.
