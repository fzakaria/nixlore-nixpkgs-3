From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openlist: init
Date: Mon, 30 Nov 2026 06:56:25 +0000
Message-ID: <543514.rc4735857457@nixpkgs.nixlore.dev>
In-Reply-To: <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
References: <543514@nixpkgs.nixlore.dev> <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543514#discussion_r4735857457
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130065625.o9CLDjl7CWWGZU3hPj0A9Q4kikIKYojlF1W8WRmZ_oI@z>

> diff --git a/nixos/tests/openlist.nix b/nixos/tests/openlist.nix
> @@ -0,0 +1,127 @@
> [...]
> +        mutableConfig = true;
> +        settings = {
> +          scheme = {
> +            # Test CAP_NET_BIND_SERVICE
> +            https_port = 443;
> +            http_port = 5244;
> +            cert_file = certs.${domain}.cert;
> +            key_file = certs.${domain}.key;

Because `certs.${domain}.key` is in `/nix/store` (world-readable), this didn't catch the `LoadCredential` bug. Staging a `0600 root:root` copy (and a `0400 root:root` `_secret` file for `jwt_secret`) via `systemd.tmpfiles.rules` will actually exercise `LoadCredential`:

```nix
      systemd.tmpfiles.rules = [
        "d /run/openlist-test-tls 0700 root root -"
        "C /run/openlist-test-tls/key.pem 0600 root root - ${certs.${domain}.key}"
        "d /run/openlist-test-secrets 0700 root root -"
        "f+ /run/openlist-test-secrets/jwt 0400 root root - test-jwt-secret"
      ];
```
