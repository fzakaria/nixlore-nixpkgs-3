From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Use `meta.tests` to link from packages to the tests that test them
Date: Sat, 04 Aug 2018 13:30:35 +0000
Message-ID: <44439.rc207708772@nixpkgs.nixlore.dev>
In-Reply-To: <44439.rc207702557@nixpkgs.nixlore.dev>
References: <44439@nixpkgs.nixlore.dev> <44439.rc207702557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44439#discussion_r207708772
X-GitHub-Login: Ekleog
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

Indeed, I had only picked the `opensmtpd` test I had written as an example for the purpose of the RFC, all tests should be added to all relevant packages, I think so too :) There appear to be ~200 of them, though, so I'm not sure all of them could reasonably go into a single PR without risking to have bitrotten before even being completed?
