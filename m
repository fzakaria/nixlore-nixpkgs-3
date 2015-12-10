From: "couchemar" <couchemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Composable docker images with Nix
Date: Thu, 10 Dec 2015 09:56:07 +0000
Message-ID: <11156.c163560652@nixpkgs.nixlore.dev>
In-Reply-To: <11156@nixpkgs.nixlore.dev>
References: <11156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11156#issuecomment-163560652
X-GitHub-Login: couchemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there  proper way to add file to image? I want to create container with Nginx with my nginx.conf:

```
with import /home/andrey/development/nixpkgs {};
with dockerTools;

let
    nginxConf = writeText "nginx.conf" (builtins.readFile ./nginx.conf);
in

buildImage {
  name = "nginx-container";
  contents = pkgs.nginx;

  config = {
    Cmd = [ "nginx -c ${nginxConf}" ];
    ExposedPorts = {
      "80/tcp" = {};
    };
  };
}
```

Image is successfully created, but when I run it, I got an error:

```
docker run -t -i nginx-container
exec: "nginx -c /nix/store/31hslif7vdy2hmc43wagc3nnhh6lzicj-nginx.conf": stat nginx -c /nix/store/31hslif7vdy2hmc43wagc3nnhh6lzicj-nginx.conf: no such file or directory
```
