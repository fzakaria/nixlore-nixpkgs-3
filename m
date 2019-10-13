From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] managesieve: init at 0.6
Date: Sun, 13 Oct 2019 05:10:27 +0000
Message-ID: <71028.rc334263052@nixpkgs.nixlore.dev>
In-Reply-To: <71028.patch.77ad50de262f@nixpkgs.nixlore.dev>
References: <71028@nixpkgs.nixlore.dev> <71028.patch.77ad50de262f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71028#discussion_r334263052
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25148,4 +25148,6 @@ in
>  
>    keycard-cli = callPackage ../tools/security/keycard-cli {};
>  
> +  managesieve = python3Packages.callPackage ../development/python-modules/managesieve {};

if it's a package it should go python-packages.nix. if it's an application you should use buildPythonPackage.
if it's because siveshell is an application, you can build it as package in python-packages.nix and alias sieveshell = toPythonApplication (managesieve), you can find examples in nixpkgs.
