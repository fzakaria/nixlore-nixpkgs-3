From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replacing modules
Date: Wed, 22 Feb 2017 23:29:36 +0000
Message-ID: <22764.rc102602335@nixpkgs.nixlore.dev>
In-Reply-To: <22764.patch.8f503ce015a1@nixpkgs.nixlore.dev>
References: <22764@nixpkgs.nixlore.dev> <22764.patch.8f503ce015a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22764#discussion_r102602335
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/disable-define-enable.nix b/lib/tests/modules/disable-define-enable.nix
> @@ -0,0 +1,5 @@
> +{ lib, ... }:
> +
> +{
> +  disabledModules = [ ./define-enable.nix ];

nit: Change `lib/tests/modules/default.nix` to add a `modulesPath` special argument, and use it to double check that we can lookup for modules as the string `"define-enable.nix"` instead of a path.
