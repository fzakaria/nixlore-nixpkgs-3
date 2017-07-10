From: "apeyroux" <apeyroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx: add listen option
Date: Mon, 10 Jul 2017 17:40:02 +0000
Message-ID: <27287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27287
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have a server that has multiple IPs. The HTTP/S server should be able to listen only on a specific IP. (Other ip must also be able to listen 80 or 443).

In a "normal" configuration I will add:
```
listen 195.154.xxx.xxx:80; 
listen 195.154.xxx.xxx:443;
```
In the "modules/services/web-servers/nginx/default.nix" file ( https://github.com/NixOS/nixpkgs/blob/02129a8788423cb0b3dd4248c1ae342866d0d7ad/nixos/modules/services/web-servers/nginx/default.nix#L129 ) there is a section with a variable "listenString". This variable is not "overloadable" via the configuration.

Can we add a listen option that takes a list of ip to listen to? Example:

`services.nginx.virtualHosts.<name>.listen = [ "192.xxx.xxx.xxx:80", "192.xxx.xxx.xxx:443 ..."] `

Nginx doc : http://nginx.org/en/docs/http/ngx_http_core_module.html#listen

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27287
