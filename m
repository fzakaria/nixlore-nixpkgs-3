From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwallet: support GPG-encrypted wallets
Date: Thu, 30 Mar 2017 23:00:30 +0000
Message-ID: <23622.rc109057636@nixpkgs.nixlore.dev>
In-Reply-To: <23622.rc104814166@nixpkgs.nixlore.dev>
References: <23622@nixpkgs.nixlore.dev> <23622.rc104814166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23622#discussion_r109057636
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
> @@ -9,11 +9,13 @@ let
>    gpgProgram = if useGnupg1 then "gpg" else "gpg2";
>  in
>  stdenv.mkDerivation rec {
> -  name = "gpgme-1.8.0";
> +  name = "gpgme-1.7.1";

> Both of these were fixed in gpgme master, and I believe we should better wait for 1.8.1 or 1.9.0 on 1.7.1.

gpgme 1.9.0 is out (#24491) and I guess we can merge it soon (just wasn't sure about `useGnupg1` change). I guess we can merge this shortly after the upgrade :smile:.
