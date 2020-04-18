From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sn0int: init at 0.18.2
Date: Sat, 18 Apr 2020 18:45:29 +0000
Message-ID: <85282.rc410735213@nixpkgs.nixlore.dev>
In-Reply-To: <85282.patch.b4a2ec0dc67e@nixpkgs.nixlore.dev>
References: <85282@nixpkgs.nixlore.dev> <85282.patch.b4a2ec0dc67e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85282#discussion_r410735213
X-GitHub-Login: worldofpeace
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

this seems weird https://github.com/kpcyrd/sn0int/blob/b4fbca4e0df80f9d72a514fb3f7d55015200a2f8/src/sandbox/mod.rs#L65 I don't know a lick of rust but `#[cfg(target_os = "openbsd")]` looks like this statement would only happen on openbsd
