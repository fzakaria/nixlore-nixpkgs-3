From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-dns: init at 0.8
Date: Mon, 20 Apr 2020 16:19:50 +0000
Message-ID: <83474.rc411512314@nixpkgs.nixlore.dev>
In-Reply-To: <83474.rc411501882@nixpkgs.nixlore.dev>
References: <83474@nixpkgs.nixlore.dev> <83474.rc411501882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83474#discussion_r411512314
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -364,8 +387,63 @@ in
> [...]
> +                    if ! dig +short CNAME "$src" | grep -qF "$target"; then
> +                      echo "Required CNAME record for $src not found."
> +                      echo "Please add the following DNS record:"
> +                      echo "  $src CNAME $target."
> +                      echo "and then run:"
> +                      echo '  systemctl restart acme-${cert}.service'
> +                      exit 1
> +                    fi

Opened https://github.com/go-acme/lego/issues/1119, https://github.com/go-acme/lego/issues/1120.
