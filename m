From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nginx: if root is in Nix store, use path's hash as ETag
Date: Tue, 16 Oct 2018 12:48:43 +0000
Message-ID: <48337.rc225523348@nixpkgs.nixlore.dev>
In-Reply-To: <48337.rc225505626@nixpkgs.nixlore.dev>
References: <48337@nixpkgs.nixlore.dev> <48337.rc225505626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48337#discussion_r225523348
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/nix-etag-1.15.4.patch b/pkgs/servers/http/nginx/nix-etag-1.15.4.patch
> @@ -0,0 +1,87 @@
> [...]
> +     ngx_str_set(&etag->key, "ETag");
> +
> +-    etag->value.data = ngx_pnalloc(r->pool, NGX_OFF_T_LEN + NGX_TIME_T_LEN + 3);
> +-    if (etag->value.data == NULL) {
> +-        etag->hash = 0;
> +-        return NGX_ERROR;
> +-    }
> ++    real = ngx_realpath(clcf->root.data, NULL);

It works as expected! Here's how to reproduce:
```
$ cat /etc/nixos/configuration.nix
{ pkgs, ... }:

let
  srv = pkgs.runCommand "srv" {} ''
    mkdir $out && echo "<!DOCTYPE html><b>Hello :-)</b>" > $out/index.html
  '';
in

{
  # ...

  services.nginx = {
    enable = true;
    package = pkgs.nginx.overrideAttrs (self: {
      patches = (self.patches or []) ++ [ ./nix-etag-1.15.4.patch ];
    });
    virtualHosts.default = {
      root = srv;
      locations."/foo".alias = "/tmp/srv";
      listen = [({ addr = "127.0.0.1"; port = 8080; })];
    };
  };
}
$ sudo curl -Lo /etc/nixos/nix-etag-1.15.4.patch \
  https://raw.githubusercontent.com/NixOS/nixpkgs/971f8e2c779f57a3dfc931161d266b2c32b1d67e/pkgs/servers/http/nginx/nix-etag-1.15.4.patch
$ mkdir -p /tmp/srv
$ echo "<!DOCTYPE html><i>correct</i>" > /tmp/srv/index.html
$ sudo nixos-rebuild switch
# Now, onto requests:
$ curl --head http://localhost:8080
HTTP/1.1 200 OK
Server: nginx
Date: Tue, 16 Oct 2018 12:46:29 GMT
Content-Type: text/html
Content-Length: 32
Last-Modified: Thu, 01 Jan 1970 00:00:01 GMT
Connection: keep-alive
ETag: "rxawlg1ivq2zjz9qgfz9anvrwwcj4j9q"
Accept-Ranges: bytes
$ curl --head http://localhost:8080/foo/
HTTP/1.1 200 OK
Server: nginx
Date: Tue, 16 Oct 2018 12:46:41 GMT
Content-Type: text/html
Content-Length: 15
Last-Modified: Tue, 16 Oct 2018 12:43:00 GMT
Connection: keep-alive
ETag: "5bc5dcd4-f"
Accept-Ranges: bytes
```
Meaning, `alias` requests override `root`.
