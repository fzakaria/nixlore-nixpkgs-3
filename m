From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sn0int: init at 0.18.2
Date: Sat, 18 Apr 2020 19:05:51 +0000
Message-ID: <85282.rc410737816@nixpkgs.nixlore.dev>
In-Reply-To: <85282.rc410735213@nixpkgs.nixlore.dev>
References: <85282@nixpkgs.nixlore.dev> <85282.rc410735213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85282#discussion_r410737816
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sn0int/default.nix b/pkgs/tools/security/sn0int/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  cargoSha256 = "1pvn0sc325b5fh29m2l6cack4qfssa4lp3zhyb1qzkb3fmw3lgcy";
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +
> +  buildInputs = [ libsodium libseccomp sqlite ];
> +
> +  # tries to read /etc/resolv.conf, hence fails in sandbox
> +  doCheck = false;

One of the dependencies ([https://github.com/kpcyrd/chrootable-https/blob/e8e8e68d0e28ccef78a365af30f53d191b48dd2c/src/dns/mod.rs](https://github.com/kpcyrd/chrootable-https/blob/e8e8e68d0e28ccef78a365af30f53d191b48dd2c/src/dns/mod.rs)) tries to read `/etc/resolv.conf` in the `checkPhase`, hencd fails in sandbox of `nix`.
Not just happen on `OpenBSD`.
