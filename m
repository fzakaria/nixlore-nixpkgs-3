From: "Hodapp87" <Hodapp87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.tt-rss: nginx presents all PHP as blank pages & 200 OK
Date: Sun, 02 Jul 2017 13:43:15 +0000
Message-ID: <27048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27048
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm on nixos-17.03. I was trying to set up Tiny Tiny RSS via [this](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/tt-rss.nix). I tried this both inside in a container, and outside of one, on two separate hosts.

The nginx configuration that this uses always seems to make PHP files render as blank pages (which makes Tiny Tiny RSS completely unusable). If I download them via `curl -v`, I see near the end something like:
```
< HTTP/1.1 200 OK
< Server: nginx
< Date: Sun, 02 Jul 2017 05:07:33 GMT
< Content-Type: text/html; charset=UTF-8
< Transfer-Encoding: chunked
< Connection: keep-alive
< X-Powered-By: PHP/7.1.5
```
indicating that the file is indeed making it to PHP.

### Steps to reproduce

Add this snippet into a configuration:
```
  services.nginx.enable = true;
  services.tt-rss.enable = true;
  services.tt-rss.root = "/var/www/ttrss";
  services.tt-rss.selfUrlPath = "http://localhost";
  services.tt-rss.database.host = "localhost";
  services.tt-rss.database.name = "tt_rss";
  services.tt-rss.database.user = "tt_rss";
  services.tt-rss.database.password = "password";
  services.tt-rss.virtualHost = "localhost";
  services.postgresql.enableTCPIP = true;
  services.postgresql.enable = true;
  services.postgresql.package = pkgs.postgresql95;
```
I don't show the steps of creating the Postgresql user & database given in `services.tt-rss.database` but it seems to make no difference; I tried both with and without this.

With this running, go to http://localhost or something like http://localhost/config.php. It seems to show always as a blank page. A few observations:

- You can put a non-PHP file inside of `services.tt-rss.root` and see that it loads that.
- You can put a PHP file completely unrelated to Tiny Tiny RSS (e.g. just a Hello World script) in that same directory and observe the same blank page behavior.
- You can request a nonexistent file and properly see a 404 error.

## Technical details

* System: 17.03.1395.9b948ea439 (Gorilla)
* Nix version: nix-env (Nix) 1.11.11
* Nixpkgs version: "17.03.1395.9b948ea439"
* Sandboxing enabled: Yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27048
