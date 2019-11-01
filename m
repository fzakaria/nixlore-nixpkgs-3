From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opensmtpd: 6.4.2p1 -> 6.6.1p1
Date: Fri, 01 Nov 2019 00:05:41 +0000
Message-ID: <72390.rc341411764@nixpkgs.nixlore.dev>
In-Reply-To: <72390.rc341410874@nixpkgs.nixlore.dev>
References: <72390@nixpkgs.nixlore.dev> <72390.rc341410874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72390#discussion_r341411764
X-GitHub-Login: flokli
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

nice catch! Indeed we should patch that too. Any idea why the nixos test didn't uncover that?
