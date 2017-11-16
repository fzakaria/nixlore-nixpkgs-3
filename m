From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add isInStore and isPath, slighly change isStorePath
Date: Thu, 16 Nov 2017 14:42:59 +0000
Message-ID: <31715.rc151431432@nixpkgs.nixlore.dev>
In-Reply-To: <31715.rc151419112@nixpkgs.nixlore.dev>
References: <31715@nixpkgs.nixlore.dev> <31715.rc151419112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31715#discussion_r151431432
X-GitHub-Login: domenkozar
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

Same could be argued that strings lose their context. It does coerce it to string (and thus import it to store), but it doesn't mean it can't be converted to another type which gets another meaning.
