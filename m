From: "medusalix" <medusalix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: init at 0.2
Date: Fri, 03 Jan 2020 23:38:53 +0000
Message-ID: <76185.rc362995145@nixpkgs.nixlore.dev>
In-Reply-To: <76185.rc361368552@nixpkgs.nixlore.dev>
References: <76185@nixpkgs.nixlore.dev> <76185.rc361368552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76185#discussion_r362995145
X-GitHub-Login: medusalix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xow/default.nix b/pkgs/misc/drivers/xow/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "medusalix";
> +    repo = "xow";
> +    rev = "v${version}";
> +    sha256 = "03ajal91xi52svzy621aa4jcdf0vj4pqd52kljam0wryrlmcpbr3";
> +  };
> +
> +  makeFlags = "BUILD=RELEASE";

As far as I understand, with user services we would get a service instance of `xow` for each user session that is currently active. That's quite problematic because only one instance can have the USB device open at the same time. I'm now using systemd's `DynamicUser` (which should be safer than running as `root`), but that didn't work with `uaccess`.
