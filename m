From: "tommy4st" <tommy4st@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] security.pam: make pam_unix.so required, not sufficient
Date: Wed, 21 Oct 2020 20:02:32 +0000
Message-ID: <52488.c713841319@nixpkgs.nixlore.dev>
In-Reply-To: <52488@nixpkgs.nixlore.dev>
References: <52488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52488#issuecomment-713841319
X-GitHub-Login: tommy4st
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For Kerberos, it's not fully working. Right now I have to choose between unlocking my gnome-keyring or using Kerberos. There is probably a problem with the following lines:

Here:
https://github.com/NixOS/nixpkgs/blob/f9bb39e2940db4634b5d7702411c6ed27d5a31ba/nixos/modules/security/pam.nix#L390
pam_auth is **required** and here:
https://github.com/NixOS/nixpkgs/blob/f9bb39e2940db4634b5d7702411c6ed27d5a31ba/nixos/modules/security/pam.nix#L406
it is **sufficient**, that means - as stated in a comment - nothing runs afterwards, but there follow necessary the pam_krb5 lines
https://github.com/NixOS/nixpkgs/blob/f9bb39e2940db4634b5d7702411c6ed27d5a31ba/nixos/modules/security/pam.nix#L413-L415

When I can disable unixAuth, Kerberos works as expected, but the Gnome Keyring here:
https://github.com/NixOS/nixpkgs/blob/f9bb39e2940db4634b5d7702411c6ed27d5a31ba/nixos/modules/security/pam.nix#L398-L399
will not be unlocked. But when I enable unixAuth, the pam_krb5 cannot be reached.
