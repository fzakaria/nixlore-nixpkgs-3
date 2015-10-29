From: "cschomburg" <cschomburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/apache-httpd: SSL requests fail in PHP because of missing certificates
Date: Thu, 29 Oct 2015 21:29:12 +0000
Message-ID: <10703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10703
X-GitHub-Login: cschomburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using simple PHP in Apache, all SSL functions fail at certificate verification (e.g. `file_get_contents("https://google.com")` or `stream_socket_client()`). Looks like Apache does not find the system root certificates.

`OpenSSL Error messages: error:14090086:SSL routines:SSL3_GET_SERVER_CERTIFICATE:certificate verify failed`

``` nix
{
  services.httpd = {
    enable = true;
    enablePHP = true;
  };
}
```

Adding `{ systemd.services.httpd.environment.SSL_CERT_FILE = "/etc/ssl/certs/ca-bundle.crt"; }` fixes this. Looks like it's related to #8247.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10703
