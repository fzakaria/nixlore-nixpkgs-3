From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Trezor GPG Agent
Date: Sun, 11 Feb 2018 08:16:42 +0000
Message-ID: <32773.rc167424673@nixpkgs.nixlore.dev>
In-Reply-To: <32773.patch.da6b9b277e00@nixpkgs.nixlore.dev>
References: <32773@nixpkgs.nixlore.dev> <32773.patch.da6b9b277e00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32773#discussion_r167424673
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -22388,18 +22388,27 @@ EOF
>    trezor_agent = buildPythonPackage rec{

We are moving Python expressions out of `pkgs/top-level/python-packages.nix` into `pkgs/development/python-modules/<module>/default.nix`.

Please move the expression there, and call it from `pkgs/top-level/python-packages.nix` using `callPackage ../development/python-modules/<package> { };`.
