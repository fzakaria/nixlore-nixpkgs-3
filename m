From: "medusalix" <medusalix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: init at 0.2
Date: Sat, 04 Jan 2020 16:31:05 +0000
Message-ID: <76185.rc363043505@nixpkgs.nixlore.dev>
In-Reply-To: <76185.rc361368552@nixpkgs.nixlore.dev>
References: <76185@nixpkgs.nixlore.dev> <76185.rc361368552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76185#discussion_r363043505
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

It certainly works, but it's limited to Ubuntu and Debian and is deprecated according to [`systemd`](https://github.com/systemd/systemd/issues/5802#issuecomment-297026399).
