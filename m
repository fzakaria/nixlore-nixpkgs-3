From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yubico-pam: init, nixos integration
Date: Sun, 31 Mar 2019 02:44:43 +0000
Message-ID: <58603.rc270648002@nixpkgs.nixlore.dev>
In-Reply-To: <58603.patch.faedd9d5277d@nixpkgs.nixlore.dev>
References: <58603@nixpkgs.nixlore.dev> <58603.patch.faedd9d5277d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58603#discussion_r270648002
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/yubico-pam/default.nix b/pkgs/development/libraries/yubico-pam/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig
> +, asciidoc, libxslt, docbook_xsl
> +, pam, yubikey-personalization, libyubikey, libykclient }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "yubico-pam";
> +  version = "2019-03-19";

```suggestion
  version = "unstable-2019-03-19";
```
