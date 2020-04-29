From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome3: add docs
Date: Wed, 29 Apr 2020 05:54:48 +0000
Message-ID: <86288.rc417081619@nixpkgs.nixlore.dev>
In-Reply-To: <86288@nixpkgs.nixlore.dev>
References: <86288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86288#discussion_r417081619
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.xml b/nixos/modules/services/x11/desktop-managers/gnome3.xml
> @@ -0,0 +1,246 @@
> [...]
> +   The following example uses <literal>xmonad</literal>:
> +  </para>
> +
> +<programlisting>
> +<xref linkend="opt-services.xserver.desktopManager.gnome3.flashback.customSessions"/> = [{
> +  wmName = &quot;xmonad&quot;;
> +  wmLabel = &quot;XMonad&quot;;
> +  wmCommand = &quot;${pkgs.haskellPackages.xmonad}/bin/xmonad&quot;;

Pandoc little overzealous with the escaping here:

```suggestion
  wmName = "xmonad";
  wmLabel = "XMonad";
  wmCommand = "${pkgs.haskellPackages.xmonad}/bin/xmonad";
```
