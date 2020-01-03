From: "medusalix" <medusalix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: init at 0.2
Date: Fri, 03 Jan 2020 19:03:57 +0000
Message-ID: <76185.rc362923768@nixpkgs.nixlore.dev>
In-Reply-To: <76185.rc361368552@nixpkgs.nixlore.dev>
References: <76185@nixpkgs.nixlore.dev> <76185.rc361368552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76185#discussion_r362923768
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

Thanks for the explanation. I've fixed some of the issues in the [`install`](https://github.com/medusalix/xow/blob/install/Makefile) branch, though I'm still unsure about the udev rules. We've basically got three options:

1. Make uinput and USB devices r/w for all users (current option, similar to [ds4drv](https://github.com/chrippa/ds4drv/blob/383dbfc8cfd20e009733bd028afa07a0040e0b77/udev/50-ds4drv.rules)).
2. Make uinput and USB devices r/w for current user (udev tag `uaccess`). What do we do in the `service` file? Only specify a single user?
3. Make uinput and USB devices r/w for a single group (could be named `xow`).

What do you think? What's the best option (both for NixOS and users building from source)?
