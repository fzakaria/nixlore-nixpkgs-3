From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printers: declarative configuration
Date: Wed, 29 May 2019 14:00:04 +0000
Message-ID: <55510.rc288582298@nixpkgs.nixlore.dev>
In-Reply-To: <55510.patch.18a5d23b55d0@nixpkgs.nixlore.dev>
References: <55510@nixpkgs.nixlore.dev> <55510.patch.18a5d23b55d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55510#discussion_r288582298
X-GitHub-Login: etu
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

The part with `\<printer-name\>` breaks eval for me with the following error:
```
intermediate.xml:3157: parser error : error parsing attribute name
and remove printers with <literal>lpadmin -x \<printer-name\></literal>.
                                                           ^
intermediate.xml:3157: parser error : attributes construct error
and remove printers with <literal>lpadmin -x \<printer-name\></literal>.
                                                           ^
intermediate.xml:3157: parser error : Couldn't find end of Start Tag printer-name line 3157
and remove printers with <literal>lpadmin -x \<printer-name\></literal>.
                                                           ^
unable to parse intermediate.xml
```
I was able to build the manual by removing `\<` and `\>` from the description.
