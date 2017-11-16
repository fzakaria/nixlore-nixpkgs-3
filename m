From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add isInStore and isPath, slighly change isStorePath
Date: Thu, 16 Nov 2017 14:00:23 +0000
Message-ID: <31715.rc151419814@nixpkgs.nixlore.dev>
In-Reply-To: <31715.rc151419112@nixpkgs.nixlore.dev>
References: <31715@nixpkgs.nixlore.dev> <31715.rc151419112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31715#discussion_r151419814
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -438,13 +438,53 @@ rec {
> [...]
> +       isInStore "/nix/store/d945ibfx9x185xf04b890y4f9g3cbb63-python-2.7.11/bin/python"
> +       => true
> +       isInStore "/nix/store/d945ibfx9x185xf04b890y4f9g3cbb63-python-2.7.11/"
> +       => true
> +       isInStore "/home/me/whatever.nix"
> +       => false
> +       isInStore ./types.nix
> +       => true

In other words, this function doesn't test whether something is in the store but whether it can be coerced to a store path in certain contexts (such as in a string anti-quotation)..
