From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] php.buildEnv: Make the exported php package overridable, improve handling of currently enabled extensions, etc
Date: Thu, 16 Apr 2020 16:36:23 +0000
Message-ID: <85026.c614761982@nixpkgs.nixlore.dev>
In-Reply-To: <85026@nixpkgs.nixlore.dev>
References: <85026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85026#issuecomment-614761982
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How to fix this code to enable build php-unit with extensions?
```
import ../make-test-python.nix ({pkgs, ...}:
 let
    testdir = pkgs.writeTextDir "www/info.php" ''
      <?php
        phpinfo();
      ?>
    '';

in {
  name = "php-fpm-nginx-test";
  meta.maintainers = with pkgs.stdenv.lib.maintainers; [ izorkin ];

  machine = { config, lib, pkgs, ... }: {
    services.unit = {
      enable = true;
      package = pkgs.unit;
      config = ''
        {
          "listeners": {
            "*:9001": {
              "application": "php_73"
            }
          },
          "applications": {
            "php_73": {
              "type": "php 7.3",
              "processes": 1,
              "user": "unit",
              "group": "unit",
              "root": "${testdir}/www",
              "index": "info.php"
            }
          }
        }
      '';
    };
  };
  testScript = ''
    machine.wait_for_unit("unit.service")
    assert "PHP Version ${pkgs.php73.version}" in machine.succeed("curl -vvv -s http://127.0.0.1:9001/")
    assert "opcache" in machine.succeed("curl -vvv -s http://127.0.0.1:9001/")
  '';
})

```
