From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opensmtpd: 6.4.2p1 -> 6.6.1p1
Date: Thu, 31 Oct 2019 23:59:52 +0000
Message-ID: <72390.rc341410874@nixpkgs.nixlore.dev>
In-Reply-To: <72390.patch.96588508bb91@nixpkgs.nixlore.dev>
References: <72390@nixpkgs.nixlore.dev> <72390.patch.96588508bb91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72390#discussion_r341410874
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/opensmtpd/default.nix b/pkgs/servers/mail/opensmtpd/default.nix
> @@ -21,8 +21,6 @@ stdenv.mkDerivation rec {
>    # See https://github.com/OpenSMTPD/OpenSMTPD/issues/885 for the `sh bootstrap`
>    # requirement
>    postPatch = ''
> -    substituteInPlace smtpd/parse.y \
> -      --replace "/usr/libexec/" "$out/libexec/opensmtpd/"

This substitution has apparently been replaced with a `PATH_LIBEXEC` `#define`, which we should override so that `PATH_LIBEXEC"/mail/mda"` etc. still works on OpenSMTPD.
