From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: Fix perl-substitution in rrsync
Date: Wed, 01 Jan 2020 00:28:12 +0000
Message-ID: <76749.rc362295167@nixpkgs.nixlore.dev>
In-Reply-To: <76749.rc362257854@nixpkgs.nixlore.dev>
References: <76749@nixpkgs.nixlore.dev> <76749.rc362257854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76749#discussion_r362295167
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/rsync/rrsync.nix b/pkgs/applications/networking/sync/rsync/rrsync.nix
> @@ -17,6 +17,7 @@ stdenv.mkDerivation {
>  
>    postPatch = ''
>      substituteInPlace support/rrsync --replace /usr/bin/rsync ${rsync}/bin/rsync
> +    substituteInPlace support/rrsync --replace /usr/bin/perl ${perl}/bin/perl

Well, if that works automatically in the fixupPhase, it would not have broken my backup processes…
