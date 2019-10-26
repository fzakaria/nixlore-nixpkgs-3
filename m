From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Trojita: PGP decryption support
Date: Sat, 26 Oct 2019 12:16:31 +0000
Message-ID: <67932.rc339298014@nixpkgs.nixlore.dev>
In-Reply-To: <67932.patch.1aeb93d55dad@nixpkgs.nixlore.dev>
References: <67932@nixpkgs.nixlore.dev> <67932.patch.1aeb93d55dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67932#discussion_r339298014
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/trojita/default.nix b/pkgs/applications/networking/mailreaders/trojita/default.nix
> @@ -1,8 +1,10 @@
>  { akonadi-contacts
>  , cmake
>  , fetchgit
> +, gnupg
>  , gpgme
>  , kcontacts
> +, kf5gpgmepp
>  , lib

remove lib here and use `with stdenv.lib` further down
