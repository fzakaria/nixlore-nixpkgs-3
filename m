From: "caadar" <caadar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-pdf: init at 3.0.1
Date: Thu, 01 Oct 2020 09:06:17 +0000
Message-ID: <82270.rc498094267@nixpkgs.nixlore.dev>
In-Reply-To: <82270.rc496362138@nixpkgs.nixlore.dev>
References: <82270@nixpkgs.nixlore.dev> <82270.rc496362138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82270#discussion_r498094267
X-GitHub-Login: caadar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cups-pdf.nix b/nixos/modules/services/printing/cups-pdf.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +in
> +
> +{
> +
> +  options = {
> +
> +    services.printing.cups-pdf = {

Seems not.  The option ```services.printing.cups-pdf``` is a subset of ```printing```, so it can be easily discoverable without polluting the cups module.
