From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ledger: init
Date: Fri, 22 Feb 2019 15:11:10 +0000
Message-ID: <55741.rc259380192@nixpkgs.nixlore.dev>
In-Reply-To: <55741.rc259360778@nixpkgs.nixlore.dev>
References: <55741@nixpkgs.nixlore.dev> <55741.rc259360778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55741#discussion_r259380192
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ledger-udev-rules/default.nix b/pkgs/os-specific/linux/ledger-udev-rules/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "ledger-udev-rules-unstable-${version}";

I think you should have
```
pname = "ledger-udev-rules";
version = "unstable-2019-02-13";
```
