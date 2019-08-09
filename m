From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-containers: add TimeoutStartSec option
Date: Fri, 09 Aug 2019 04:07:24 +0000
Message-ID: <65661.rc312322834@nixpkgs.nixlore.dev>
In-Reply-To: <65661.rc309252602@nixpkgs.nixlore.dev>
References: <65661@nixpkgs.nixlore.dev> <65661.rc309252602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65661#discussion_r312322834
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -419,6 +423,7 @@ let
>      {
>        extraVeths = {};
>        additionalCapabilities = [];
> +      timeoutStartSec = null;

Needed because of this:
https://github.com/NixOS/nixpkgs/blob/92f30b03a7145dc20b4b43d41685405a38ff1167/nixos/modules/virtualisation/containers.nix#L692-L693

So these values are used for this service template, where null gets translated to it not being set
