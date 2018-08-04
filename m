From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Use `meta.tests` to link from packages to the tests that test them
Date: Sat, 04 Aug 2018 07:47:31 +0000
Message-ID: <44439.rc207702557@nixpkgs.nixlore.dev>
In-Reply-To: <44439.patch.02e1f00ffdd0@nixpkgs.nixlore.dev>
References: <44439@nixpkgs.nixlore.dev> <44439.patch.02e1f00ffdd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44439#discussion_r207702557
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dovecot/default.nix b/pkgs/servers/mail/dovecot/default.nix
> @@ -74,5 +74,8 @@ stdenv.mkDerivation rec {
>      description = "Open source IMAP and POP3 email server written with security primarily in mind";
>      maintainers = with stdenv.lib.maintainers; [ peti rickynils fpletz ];
>      platforms = stdenv.lib.platforms.unix;
> +    tests = [
> +      (import ../../../../nixos/tests/opensmtpd.nix {})

There should also be a link to `nixos/tests/dovecot.nix`.
