From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] displayManager, windowManager, desktopManager: use extensible option types
Date: Sun, 04 Jun 2017 03:52:18 +0000
Message-ID: <20271.rc119999978@nixpkgs.nixlore.dev>
In-Reply-To: <20271.rc119984954@nixpkgs.nixlore.dev>
References: <20271@nixpkgs.nixlore.dev> <20271.rc119984954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20271#discussion_r119999978
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1709.xml b/nixos/doc/manual/release-notes/rl-1709.xml
> @@ -89,6 +89,56 @@ rmdir /var/lib/ipfs/.ipfs
> [...]
> +services.xserver.windowManager.i3.enable = true;
> +</programlisting>
> +      Should be changed to:
> +<programlisting>
> +services.xserver.windowManager.select = [ "i3" ];
> +</programlisting>
> +      Note: This option is a list because it is possible to enable multiple window managers at the same time.
> +      If multiple window managers are set, the first in the list will become the default one.

Which TODO are you refering to? I have tested with a [simple example](https://gist.github.com/ericsagnes/10eb6421f9e5b994a43b18cee78b6514) and it seem that `mkOrder` is working as expected, but I might be missing something.
