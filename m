From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC/RDY] neomutt: 2017-12-08 -> 2017-12-15
Date: Sat, 23 Dec 2017 23:26:27 +0000
Message-ID: <32546.rc158590867@nixpkgs.nixlore.dev>
In-Reply-To: <32546.patch.daf0293fcf50@nixpkgs.nixlore.dev>
References: <32546@nixpkgs.nixlore.dev> <32546.patch.daf0293fcf50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32546#discussion_r158590867
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/neomutt/default.nix b/pkgs/applications/networking/mailreaders/neomutt/default.nix
> @@ -15,24 +18,26 @@ let
> [...]
>  
>    buildInputs = [
>      cyrus_sasl gss gpgme kerberos libidn ncurses
> -    notmuch openssl perl lmdb
> +    notmuch openssl perl lmdb gettext
>      mime-types
> -  ];
> +    nullmailer # default to null, so its optional.

The default is with nullmailer. `nullmailer ? null` only tells the users reading this file that it is supported to override `nullmailer` with `null`.

I don't see why this dependency should be disabled by default, only the comment is confusing.
