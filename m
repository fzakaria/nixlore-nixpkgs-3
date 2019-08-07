From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printers: declarative configuration
Date: Wed, 07 Aug 2019 19:08:04 +0000
Message-ID: <55510.rc311716778@nixpkgs.nixlore.dev>
In-Reply-To: <55510.rc288582298@nixpkgs.nixlore.dev>
References: <55510@nixpkgs.nixlore.dev> <55510.rc288582298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55510#discussion_r311716778
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -0,0 +1,111 @@
> [...]
> +      };
> +      ensurePrinters = mkOption {
> +        description = ''
> +          Will regularly ensure that the given CUPS printers are configured as declared here.
> +          If a printer's options are manually changed afterwards, they will be overwritten eventually.
> +          This option will never delete any printer, even if removed from this list.
> +          You can check existing printers with <literal>lpstat -s</literal>
> +          and remove printers with <literal>lpadmin -x \<printer-name\></literal>.

Could have guessed that, admittedly. Gauging between using the regular `<option>` syntax for required man page arguments and keeping to the lpadmin man page which does not use anything like that, I switched back to `<option>`.
