From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slim: reintroduce
Date: Fri, 13 Dec 2019 12:05:29 +0000
Message-ID: <75389.c565418115@nixpkgs.nixlore.dev>
In-Reply-To: <75389@nixpkgs.nixlore.dev>
References: <75389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75389#issuecomment-565418115
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> @@ -39,7 +39,7 @@
>    can select an alternative one by picking one of the following lines:
>  <programlisting>
>  <xref linkend="opt-services.xserver.displayManager.sddm.enable"/> = true;
> -<xref linkend="opt-services.xserver.displayManager.gdm.enable"/> = true;
> +<xref linkend="opt-services.xserver.displayManager.slim.enable"/> = true;
>
> ```suggestion
> <xref linkend="opt-services.xserver.displayManager.gdm.enable"/> = true;
> <xref linkend="opt-services.xserver.displayManager.slim.enable"/> = true; # limited integration
> ```
Done.

>> @@ -146,7 +146,7 @@ xlink:href="https://nixos.org/nixpkgs/manual/#sec-package-naming">
>        />), and to extend
>     it in each backend module
>     (<xref
> -      linkend='ex-option-declaration-eot-backend-gdm' />,
> +      linkend='ex-option-declaration-eot-backend-slim' />,
>
> ```suggestion
>       linkend='ex-option-declaration-eot-backend-gdm' />,
>     <xref
>       linkend='ex-option-declaration-eot-backend-slim' />,
> ```
>> @@ -167,11 +167,11 @@ services.xserver.displayManager.enable = mkOption {
>  };</screen>
>    </example>
>
> -  <example xml:id='ex-option-declaration-eot-backend-gdm'>
> -   <title>Extending <literal>services.xserver.displayManager.enable</literal> in the <literal>gdm</literal> module</title>
> +  <example xml:id='ex-option-declaration-eot-backend-slim'>
>
> Better use fully-featured DM here:
>
> ```suggestion
>   <example xml:id='ex-option-declaration-eot-backend-gdm'>
> ```
>> @@ -167,11 +167,11 @@ services.xserver.displayManager.enable = mkOption {
>  };</screen>
>    </example>
>
> -  <example xml:id='ex-option-declaration-eot-backend-gdm'>
> -   <title>Extending <literal>services.xserver.displayManager.enable</literal> in the <literal>gdm</literal> module</title>
> +  <example xml:id='ex-option-declaration-eot-backend-slim'>
> +   <title>Extending <literal>services.xserver.displayManager.enable</literal> in the <literal>slim</literal> module</title>
>
> ```suggestion
>    <title>Extending <literal>services.xserver.displayManager.enable</literal> in the <literal>gdm</literal> module</title>
> ```
>>  <screen>
>  services.xserver.displayManager.enable = mkOption {
> -  type = with types; nullOr (enum [ "gdm" ]);
> +  type = with types; nullOr (enum [ "slim" ]);
>
> ```suggestion
>   type = with types; nullOr (enum [ "gdm" ]);
> ```
Basically, you want me to edit examples in `doc/manual/development/option-declarations.xml`. I think this a) should be outside of the scope of this PR, b) makes no sense, these are examples for module developers, not `configuration.nix` examples.

>> @@ -261,6 +261,7 @@ in rec {
>            inherit require;
>            virtualisation.memorySize = 1024;
>            services.xserver.enable = true;
> +          services.xserver.displayManager.slim.enable = false;
>
> IMHO, we should keep the default DM in tests.
>
>> @@ -248,6 +248,7 @@ in rec {
>            inherit require;
>            virtualisation.memorySize = 1024;
>            services.xserver.enable = true;
> +          services.xserver.displayManager.slim.enable = false;
>
> Same here.

Done.

>> @@ -1,9 +1,9 @@
>  # This module declares the options to define a *display manager*, the
> -# program responsible for handling X logins (such as LightDM, GDM, or SDDM).
> -# The display manager allows the user to select a *session
> -# type*. When the user logs in, the display manager starts the
> +# program responsible for handling X logins (such as xdm, gdb, or
>
> ```suggestion
> # program responsible for handling X logins (such as LightDM, GDM, SDDM, or
> ```
Done.

>> @@ -321,14 +321,15 @@ in
>          execCmd = mkOption {
>            type = types.str;
>            example = literalExample ''
> -            "''${pkgs.lightdm}/bin/lightdm"
> +            "''${pkgs.slim}/bin/slim"
>
> Let’s keep it on the down low.
>
> ```suggestion
>             "''${pkgs.lightdm}/bin/lightdm"
> ```
>
>>            '';
>            description = "Command to start the display manager.";
>          };
>
>          environment = mkOption {
>            type = types.attrsOf types.unspecified;
>            default = {};
> +          example = { SLIM_CFGFILE = "/etc/slim.conf"; };
>
> I do not think it is good idea to include it in the example, as it will conflict with the SLiM module when used.

Done.

>> @@ -0,0 +1,42 @@
> +{ stdenv, fetchFromGitHub, fetchpatch, cmake, pkgconfig, xorg, libjpeg, libpng

All of those done.
