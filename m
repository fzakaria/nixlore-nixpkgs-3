From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mysql.initialScript appears to be broken
Date: Sat, 06 Dec 2014 14:00:24 +0000
Message-ID: <5227.c65897825@nixpkgs.nixlore.dev>
In-Reply-To: <5227@nixpkgs.nixlore.dev>
References: <5227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5227#issuecomment-65897825
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fully contained configuration.nix (still for virtualbox image):
```
{ config, pkgs, ... }:
let foo = pkgs.writeText "a.sql"
''
CREATE USER 'jeffrey'@'localhost';
'';
in
 rec {
  imports = [ <nixos/modules/installer/virtualbox-demo.nix> ];
  services.sshd.enable = true;
  services.mysql.enable = true;
  services.ntp.enable = false;
  services.mysql.package = pkgs.mysql55;
  services.mysql.initialScript = "$foo/a.sql"; 
}
```
I expect the `jeffrey` user exists after running `nixos-rebuild switch` with the above configuration.
