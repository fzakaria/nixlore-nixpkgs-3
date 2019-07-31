From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-containers: add TimeoutStartSec option
Date: Wed, 31 Jul 2019 14:29:27 +0000
Message-ID: <65661.rc309252602@nixpkgs.nixlore.dev>
In-Reply-To: <65661.patch.eba686ddfad9@nixpkgs.nixlore.dev>
References: <65661@nixpkgs.nixlore.dev> <65661.patch.eba686ddfad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65661#discussion_r309252602
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -419,6 +423,7 @@ let
>      {
>        extraVeths = {};
>        additionalCapabilities = [];
> +      timeoutStartSec = null;

I don't understand why i had to add this line, but without it the evaluation fails with this error:

`attribute 'timeoutStartSec' missing, at /home/davidak/code/nixpkgs/nixos/modules/virtualisation/containers.nix:258:23`
