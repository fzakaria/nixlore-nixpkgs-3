From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charles: split into versions (major releases)
Date: Sat, 23 Feb 2019 06:25:50 +0000
Message-ID: <56159.rc259568186@nixpkgs.nixlore.dev>
In-Reply-To: <56159.patch.e15254613dbf@nixpkgs.nixlore.dev>
References: <56159@nixpkgs.nixlore.dev> <56159.patch.e15254613dbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56159#discussion_r259568186
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
> @@ -1,48 +1,79 @@
> [...]
> +      , makeDesktopItem, jre
>  
> -  src = fetchurl {
> -    url = "https://www.charlesproxy.com/assets/release/${version}/charles-proxy-${version}.tar.gz";
> -    sha256 = "1nycw3wpbfwj4ijjaq5k0f4xipj8j605fs0yjzgl66gmv7r583rd";
> -  };
> +      # for overwriting
> +      , this, self

this and self are passed in but are not being used within the generic function. I think you're missing the [passthru block](https://github.com/NixOS/nixpkgs/blob/309c6d315bf6b5376ddc2f9d57a0c8b2ab1b4825/pkgs/servers/sql/postgresql/default.nix#L108-L122)
