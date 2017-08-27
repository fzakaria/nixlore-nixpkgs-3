From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Turn boot.kernelParams into an attribute set
Date: Sun, 27 Aug 2017 09:36:34 +0000
Message-ID: <28593.rc135407051@nixpkgs.nixlore.dev>
In-Reply-To: <28593.patch.6fb98da07578@nixpkgs.nixlore.dev>
References: <28593@nixpkgs.nixlore.dev> <28593.patch.6fb98da07578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28593#discussion_r135407051
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -54,9 +54,76 @@ in
> [...]
> +      example = [ "--crash-shell" "--crash-vt=1" ];
> +      description = ''
> +        Arguments passed to <citerefentry>
> +          <refentrytitle>init</refentrytitle>
> +          <manvolnum>1</manvolnum>
> +        </citerefentry> via kernel parameters.
> +
> +        You could directly use <option>boot.kernelParams</option> to do the

This needs `<para>` if you want the paragraph breaks to show up in the docs.
