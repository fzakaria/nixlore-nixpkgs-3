From: "exyi" <exyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nginx: add proxy_ssl_server_name to recommended proxy settings
Date: Thu, 22 Aug 2019 14:09:12 +0000
Message-ID: <67258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67258
X-GitHub-Login: exyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was setting up a nginx reverse proxy to a server with TLS (Caddy) and got stuck for a while, because nginx is not forwarding server names in TLS connection. It is already forwarding the name in a `Host` header [as it's in recommended proxy settings](https://github.com/NixOS/nixpkgs/blob/release-19.03/nixos/modules/services/web-servers/nginx/default.nix#L29).

When an option [proxy_ssl_server_name](http://nginx.org/en/docs/http/ngx_http_proxy_module.html#proxy_ssl_server_name) is added to `extraConfig`, it works as expected. I think it would be worth it to add `proxy_ssl_server_name on`, in case it's a proxy for https server. It should not affect http without TLS in any way.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67258
