From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printers: declarative configuration
Date: Tue, 08 Oct 2019 08:39:07 +0000
Message-ID: <55510.rc332394914@nixpkgs.nixlore.dev>
In-Reply-To: <55510.patch.18a5d23b55d0@nixpkgs.nixlore.dev>
References: <55510@nixpkgs.nixlore.dev> <55510.patch.18a5d23b55d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55510#discussion_r332394914
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -0,0 +1,135 @@
> [...]
> +  printerName = (types.addCheck (types.strMatching "[[:graph:]]+") noInvalidChars)
> +    // { description = "printable string without spaces, # and /"; };
> +
> +
> +in {
> +  options = {
> +    hardware.printers = {
> +      ensureDefaultPrinter = mkOption {

Can we drop the "ensure" part? It seems redundant.
