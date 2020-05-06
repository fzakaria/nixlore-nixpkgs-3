From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome3: add docs
Date: Wed, 06 May 2020 19:15:17 +0000
Message-ID: <86288.rc421031101@nixpkgs.nixlore.dev>
In-Reply-To: <86288@nixpkgs.nixlore.dev>
References: <86288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86288#discussion_r421031101
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.xml b/nixos/modules/services/x11/desktop-managers/gnome3.xml
> @@ -0,0 +1,250 @@
> [...]
> +   <title>Can I use LightDM with GNOME?</title>
> +
> +   <para>
> +    Yes you can, and any other display-manager in NixOS.
> +   </para>
> +
> +   <para>
> +    However, it doesn’t work correctly for the wayland session of GNOME yet, and

IIRC it works with sddm at least, not sure what's the status for LightDM after the wayland session patches. Though I don't mind pushing people towards gdm (would be nice having `gnome3.enable = true` enable gdm by default, but that requires some reworking how we enable display-managers, so).
