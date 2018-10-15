From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request for private cache proxy
Date: Mon, 15 Oct 2018 10:50:55 +0000
Message-ID: <48454.c429802430@nixpkgs.nixlore.dev>
In-Reply-To: <48454@nixpkgs.nixlore.dev>
References: <48454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48454#issuecomment-429802430
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could use the `nginx` module  and set up a `virtualHost` with that config inside.
Due to the merging behaviour of nixos modules, this will work, even if you already defined
nginx somewhere else. (Unless a `virtualHost` called `cache.arianvp.me`) already exists


```
systemd.tmpfiles.rules = [ "d /data/nginx/nar/temp" "d /data/nginx/nar/store" ];
services.nginx = {
  enable = true;
  virtualHosts."cache.acme.corp" = {
    locations = {
      "~ ^/nix-cache-info".extraConfig = ''
      proxy_store        on;
      proxy_store_access user:rw group:rw all:r;
      proxy_temp_path    /data/nginx/nix-cache-info/temp;
      root               /data/nginx/nix-cache-info/store;

      proxy_set_header Host "cache.nixos.org";
      proxy_pass https://cache.nixos.org;
      '';

      };
      "~ ^/nar/.+$".extraConfig = ''
      proxy_store        on;
      proxy_store_access user:rw group:rw all:r;
      proxy_temp_path    /data/nginx/nar/temp;
      root               /data/nginx/nar/store;

      proxy_set_header Host "cache.nixos.org";
      proxy_pass https://cache.nixos.org;
      '';
    };
  };
};

```
