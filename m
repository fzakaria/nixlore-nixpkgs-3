From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Package modem-manager-gui
Date: Wed, 24 Oct 2018 10:14:59 +0000
Message-ID: <48959.rc227727585@nixpkgs.nixlore.dev>
In-Reply-To: <48959.patch.6d34e36ed7a9@nixpkgs.nixlore.dev>
References: <48959@nixpkgs.nixlore.dev> <48959.patch.6d34e36ed7a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48959#discussion_r227727585
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/modem-manager-gui/default.nix b/pkgs/applications/networking/modem-manager-gui/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  preConfigure = ''
> +    sed -i 's|! test -e "/usr/include/gdbm/gdbm.h"|false|' configure
> +    sed -i "s|/etc/NetworkManager/dispatcher.d|$out/etc/NetworkManager/dispatcher.d|" src/scripts/Makefile
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://linuxonly.ru/page/modem-manager-gui;
> +    description = "A simple GTK+ based GUI compatible with Modem manager, Wader and oFono system services able to control EDGE/3G/4G broadband modem specific functions. You can check balance of your SIM card, send or receive SMS messages, control mobile traffic consumption and more.";

You might want to wrap this using `''`

```suggestion
    description = ''
      A simple GTK+ based GUI compatible with Modem manager, Wader and oFono
      system services able to control EDGE/3G/4G broadband modem specific
      functions. You can check balance of your SIM card, send or receive SMS
      messages, control mobile traffic consumption and more.
    '';
```
