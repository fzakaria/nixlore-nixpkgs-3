From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printers: declarative configuration
Date: Mon, 18 Nov 2019 23:21:18 +0000
Message-ID: <55510.rc347661243@nixpkgs.nixlore.dev>
In-Reply-To: <55510.rc332394914@nixpkgs.nixlore.dev>
References: <55510@nixpkgs.nixlore.dev> <55510.rc332394914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55510#discussion_r347661243
X-GitHub-Login: florianjacob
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

@edolstra You see a conceptual difference between `ensurePrinters` and `ensureDefaultPrinter` here, and therefore it's redundant for `defaultPrinter` but not for `ensurePrinters`, is that correct? I'm at your service. Maybe you could provide some general guidance on this, though?

I started to use those `ensure` prefixes to mark options that can only be enforced on a best effort basis on each service reload. In this concrete case, both `ensurePrinters` and `ensureDefaultPrinter` are translated into `lpadmin` command. I can't stop the user from modifying printers / change default printer, but the state will be restored. In case of `ensurePrinters`, I deliberately do not try to delete non-listed printers that the user might have added manually. Similar options in NixOS exist though which don't have that prefix.

[There's a discussion going on about that, sparked off by similar mysql / postgresql options](https://github.com/NixOS/nixpkgs/pull/68353)
I explained [my point there](https://github.com/NixOS/nixpkgs/pull/68353#issuecomment-555250666) as well.

**EDIT:** corrected link to discussion
