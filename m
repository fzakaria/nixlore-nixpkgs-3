From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome3: add docs
Date: Tue, 01 Dec 2020 08:38:12 +0000
Message-ID: <86288.rc533157456@nixpkgs.nixlore.dev>
In-Reply-To: <86288@nixpkgs.nixlore.dev>
References: <86288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86288#discussion_r533157456
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.xml b/nixos/modules/services/x11/desktop-managers/gnome3.xml
> @@ -0,0 +1,250 @@
> [...]
> +
> +   <para>
> +    If you’d only like certain omissions you can use <xref linkend="opt-environment.gnome3.excludePackages"/>.
> +    Note, this only removes things installed in the gnome3 module from <xref linkend="opt-environment.systemPackages"/>.
> +    Certain applications require an entire nixos module, like <literal>evince</literal> or <literal>geary</literal>.
> +    This means using <xref linkend="opt-environment.gnome3.excludePackages"/> won't disable them properly.
> +    Those default applications are listed <link xlink:href="https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/desktop-managers/gnome3.nix#L364">here</link>,
> +    and you should set the value of the enable options to <literal>false</literal> to disable them.

The option has been extended to core utilities in https://github.com/NixOS/nixpkgs/pull/98510. Though services or GNOME core still cannot be disabled this way.
