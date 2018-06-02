From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Add NetworkManager-sstp
Date: Sat, 02 Jun 2018 11:44:22 +0000
Message-ID: <28616.rc192557709@nixpkgs.nixlore.dev>
In-Reply-To: <28616.patch.b074e55c865a@nixpkgs.nixlore.dev>
References: <28616@nixpkgs.nixlore.dev> <28616.patch.b074e55c865a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28616#discussion_r192557709
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/sstp.nix b/pkgs/tools/networking/network-manager/sstp.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +    substituteInPlace ./src/nm-sstp-service.c \
> +      --replace /sbin/sstp-client ${sstp-client}/bin/sstp-client \
> +      --replace /sbin/pppd ${ppp}/bin/pppd
> +  '';
> +
> +  configureFlags =
> +    if withGnome then "--with-gnome --with-gtkver=3" else "--without-gnome";

`configureFlags` are preferred to form a list instead of string of space-separated list. This will be more future-proof (https://github.com/NixOS/nixpkgs/pull/15799).
