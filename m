From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.phpfpm.pools.<name>.phpEnv` values are not quoted
Date: Wed, 20 May 2020 13:06:37 +0000
Message-ID: <79469.c631461513@nixpkgs.nixlore.dev>
In-Reply-To: <79469@nixpkgs.nixlore.dev>
References: <79469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79469#issuecomment-631461513
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Environment variables can only be strings so we could just quote everything and let people use `extraConfig` if they need expressions as you suggest.

The problem is, it is not clear how to escape things correctly. In my experiments, the only working solution is disabling `clear_env` and setting the environment variables for the systemd service:
```nix
import ../make-test-python.nix ({pkgs, lib, php, ...}: {
  name = "php-${php.version}-fpm-nginx-test";
  meta.maintainers = lib.teams.php.members;

  nodes.machine = { config, lib, pkgs, ... }: {
    environment.systemPackages = [ php ];

    services.nginx = {
      enable = true;

      virtualHosts."phpfpm" =
        let
          testdir = pkgs.writeTextDir "web/index.php" "<?php for($i = 1; $i <= 6; $i++) { echo 'test' . $i . '='. $_ENV['test' . $i] . PHP_EOL; }";
        in
        {
          root = "${testdir}/web";
          locations."~ \\.php$".extraConfig = ''
            fastcgi_pass unix:${config.services.phpfpm.pools.foobar.socket};
            fastcgi_index index.php;
            include ${config.services.nginx.package}/conf/fastcgi_params;
            include ${pkgs.nginx}/conf/fastcgi.conf;
          '';
          locations."/" = {
            tryFiles = "$uri $uri/ index.php";
            index = "index.php index.html index.htm";
          };
        };
    };

    services.phpfpm.pools."foobar" = {
      user = "nginx";
      phpPackage = php;
      settings = {
        "listen.group" = "nginx";
        "listen.mode" = "0600";
        "listen.owner" = "nginx";
        "pm" = "dynamic";
        "pm.max_children" = 5;
        "pm.max_requests" = 500;
        "pm.max_spare_servers" = 3;
        "pm.min_spare_servers" = 1;
        "pm.start_servers" = 2;
      };
      phpEnv = {
        test1 = "$2y$10$test1";
        test2 = ''"${lib.escape [ "\\" "\"" ] "$2y$10$test2"}"'';
        test3 = ''"${lib.escape [ "\\" "\"" "$" ] "$2y$10$test3"}"'';
        test4 = "'${lib.escape [ "\\" "\'" ] "$2y$10$test4"}'";
        test5 = "'${lib.escape [ "\\" "\'" "$" ] "$2y$10$test5"}'";
      };
      phpOptions = ''
        ; Set up $_ENV superglobal.
        ; http://php.net/request-order
        variables_order = "EGPCS"
      '';
      settings = {
        clear_env = false;
      };
    };

    systemd.services.phpfpm-foobar.environment = {
      test6 = "$2y$10$test6";
    };
  };

  testScript = { ... }: ''
    machine.wait_for_unit("nginx.service")
    machine.wait_for_unit("phpfpm-foobar.service")

    # Check so we get an evaluated PHP back
    response = machine.succeed("curl -s http://127.0.0.1:80/")
    print(response)
    assert "$2y$10$test1" in response, "test1 not detected"
    assert "$2y$10$test2" in response, "test2 not detected"
    assert "$2y$10$test3" in response, "test3 not detected"
    assert "$2y$10$test4" in response, "test4 not detected"
    assert "$2y$10$test5" in response, "test5 not detected"
    assert "$2y$10$test6" in response, "test6 not detected"
  '';
})

```
will print
```
test1=
test2=
test3=
test4=
test5=\$2y\$10\$test5
test6=$2y$10$test6
```
