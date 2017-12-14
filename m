From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC/RDY] neomutt: 2017-12-08 -> 2017-12-15
Date: Thu, 14 Dec 2017 21:08:51 +0000
Message-ID: <32546.rc157062236@nixpkgs.nixlore.dev>
In-Reply-To: <32546.patch.daf0293fcf50@nixpkgs.nixlore.dev>
References: <32546@nixpkgs.nixlore.dev> <32546.patch.daf0293fcf50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32546#discussion_r157062236
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/neomutt/default.nix b/pkgs/applications/networking/mailreaders/neomutt/default.nix
> @@ -1,6 +1,10 @@
>  { stdenv, fetchFromGitHub, which, autoreconfHook, makeWrapper, writeScript,
>  ncurses, perl , cyrus_sasl, gss, gpgme, kerberos, libidn, notmuch, openssl,
> -lmdb, libxslt, docbook_xsl, docbook_xml_dtd_42, mime-types }:
> +lmdb, libxslt, docbook_xsl, docbook_xml_dtd_42, mime-types
> +, withSendmail ? false, nullmailer

Instead of doing `,withFeature ? false, feature` you could just do: `feature ? null`.

Since `null` values are ignored within `buildInputs` you could also simplify the expression there.
