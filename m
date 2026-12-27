From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests/snid: test that it proxies
Date: Sun, 27 Dec 2026 13:05:39 +0000
Message-ID: <508142.rc5066411743@nixpkgs.nixlore.dev>
In-Reply-To: <508142.patch.664dddb64b0e@nixpkgs.nixlore.dev>
References: <508142@nixpkgs.nixlore.dev> <508142.patch.664dddb64b0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508142#discussion_r5066411743
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/snid.nix b/nixos/tests/snid.nix
> @@ -1,30 +1,83 @@
> [...]
> +      ''
> +        mkdir -p $out
> +        openssl req -x509 \
> +          -subj '/CN=${domain}/' \
> +          -addext 'subjectAltName = DNS:${domain}' \
> +          -keyout "$out/key.pem" \
> +          -out "$out/cert.pem" -noenc
> +      '';

Significant build impurity, but not a problem if you build on a single host, and usually not on hydra either.
You could move the certification generation into the `testScript` instead, which then also makes the scenario somewhat more realistic, having separately deployed keys that are not in the store.
