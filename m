From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-syslog: fix missing cmxa file
Date: Wed, 27 Mar 2019 13:02:55 +0000
Message-ID: <58435.rc269548690@nixpkgs.nixlore.dev>
In-Reply-To: <58435.patch.b3876e522ebd@nixpkgs.nixlore.dev>
References: <58435@nixpkgs.nixlore.dev> <58435.patch.b3876e522ebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58435#discussion_r269548690
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/syslog/default.nix b/pkgs/development/ocaml-modules/syslog/default.nix
> @@ -15,6 +15,8 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ ocaml findlib ];
>  
> +  buildPhase = "make all opt";

Please use `buildFlags` (see https://nixos.org/nixpkgs/manual/#build-phase).
