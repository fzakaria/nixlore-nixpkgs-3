From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] fitnesstrax: init at 0.1.0
Date: Thu, 26 Mar 2020 19:24:57 +0000
Message-ID: <83336.rc398834423@nixpkgs.nixlore.dev>
In-Reply-To: <83336.patch.677618682a1a@nixpkgs.nixlore.dev>
References: <83336@nixpkgs.nixlore.dev> <83336.patch.677618682a1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83336#discussion_r398834423
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fitnesstrax/default.nix b/pkgs/applications/misc/fitnesstrax/default.nix
> @@ -0,0 +1,44 @@
> +{ pkgs,
> +  fetchFromGitHub ? pkgs.fetchFromGitHub,
> +  stdenv ? pkgs.stdenv,
> +  rustPlatform ? pkgs.rustPlatform,
> +  wrapGAppsHook ? pkgs.wrapGAppsHook,
> +}:

```suggestion
{ pkgs
, fetchFromGitHub
,  stdenv
,  rustPlatform
, wrapGAppsHook
}:
```

callPackage is going to fill this in properly already
