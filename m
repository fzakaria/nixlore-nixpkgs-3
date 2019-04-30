From: "cybre-finn" <cybre-finn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluej-bin: init at 414
Date: Tue, 30 Apr 2019 10:59:56 +0000
Message-ID: <59718.rc279705360@nixpkgs.nixlore.dev>
In-Reply-To: <59718.rc279198201@nixpkgs.nixlore.dev>
References: <59718@nixpkgs.nixlore.dev> <59718.rc279198201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59718#discussion_r279705360
X-GitHub-Login: cybre-finn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/bluej-bin/default.nix b/pkgs/applications/editors/bluej-bin/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchurl, makeWrapper, unzip, jetbrains

Well, this should've been `jetbrains-jdk` not `jetbrains`. BlueJ needs JavaFX, so no openjdk here (#50418).
Will fix this.
