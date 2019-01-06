From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nginx shouldn't use full.pem for ssl_trusted_certificate
Date: Sun, 06 Jan 2019 10:34:11 +0000
Message-ID: <53493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53493
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
https://github.com/NixOS/nixpkgs/blob/be1c03ddaf867e9a58499cd790d5cd72cffc6fca/nixos/modules/services/web-servers/nginx/default.nix#L14-L24
full.pem = fullchain.pem + key.pem, but quoting the [documentation](http://nginx.org/en/docs/http/ngx_http_ssl_module.html#ssl_stapling_verify):
>For verification to work, the certificate of the server certificate issuer, the root certificate, and all intermediate certificates should be configured as trusted using the ssl_trusted_certificate directive.

This corresponds to just fullchain.pem, so the current value is not correct.

### Steps to reproduce
N/A

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.09.932.09195057114 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09.932.09195057114"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

(I don't think this is relevant here)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53493
