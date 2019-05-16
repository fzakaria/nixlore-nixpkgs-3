From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmind: 7.5-update1 -> 8-update8
Date: Thu, 16 May 2019 17:28:52 +0000
Message-ID: <61224.rc284817385@nixpkgs.nixlore.dev>
In-Reply-To: <61224.patch.42c8cb61c616@nixpkgs.nixlore.dev>
References: <61224@nixpkgs.nixlore.dev> <61224.patch.42c8cb61c616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61224#discussion_r284817385
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xmind/default.nix b/pkgs/applications/misc/xmind/default.nix
> @@ -1,42 +1,70 @@
> [...]
> -    url = "http://dl2.xmind.net/xmind-downloads/${name}-linux_i386.deb";
> -    sha256 = "04kr6pw0kwy715bp9wcnqnw1k5wl65xa87lhljrskm291p402jy1";
> -  } else if stdenv.hostPlatform.system == "x86_64-linux" then fetchurl {
> -    url = "http://dl2.xmind.net/xmind-downloads/${name}-linux_amd64.deb";
> -    sha256 = "1j2ynhk7p3m3vd6c4mjwpnlzqgfj5c4q3zydab3nfwncwx6gaqj9";
> -  } else throw "platform ${stdenv.hostPlatform.system} not supported!";
> +  src = fetchurl {
> +    url = "https://xmind.net/xmind/downloads/${name}-linux.zip";

`fetchzip` doesn't work?
