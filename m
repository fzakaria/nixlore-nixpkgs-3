From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luadbi: 0.7.1 -> 0.7.2
Date: Tue, 11 Jun 2019 04:41:05 +0000
Message-ID: <62964.c500684060@nixpkgs.nixlore.dev>
In-Reply-To: <62964@nixpkgs.nixlore.dev>
References: <62964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62964#issuecomment-500684060
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ teto me used this test:
```
import ./make-test.nix {
  name = "prosody";

  machine = { pkgs, ... }: {
    services.prosody = {
      enable = true;
      # TODO: use a self-signed certificate
      c2sRequireEncryption = false;
      extraConfig = ''
        storage = "sql"
        sql = {
          driver = "MySQL";
          database = "prosody";
          host = "localhost";
          port = 3306;
          username = "prosody";
          password = "password123";
        };
      '';
      virtualHosts.test = {
        domain = "example.com";
        enabled = true;
      };
    };
    services.mysql.enable = true;
    services.mysql.initialScript = pkgs.writeText "mysql_init.sql" ''
      CREATE DATABASE prosody;
      CREATE USER 'prosody'@'localhost' IDENTIFIED BY 'password123';
      GRANT ALL PRIVILEGES ON prosody.* TO 'prosody'@'localhost';
      FLUSH PRIVILEGES;
    '';
    services.mysql.package = pkgs.mariadb;

    environment.systemPackages = [
      (pkgs.callPackage ./xmpp-sendmessage.nix {})
    ];
  };

  testScript = ''
    $machine->waitForUnit('mysql.service');
    $machine->waitForUnit('prosody.service');
    $machine->succeed('prosodyctl status') =~ /Prosody is running/;

    # set password to 'nothunter2' (it's asked twice)
    $machine->succeed('yes nothunter2 | prosodyctl adduser cthon98@example.com');
    # set password to 'y'
    $machine->succeed('yes | prosodyctl adduser azurediamond@example.com');
    # correct password to 'hunter2'
    $machine->succeed('yes hunter2 | prosodyctl passwd azurediamond@example.com');

    $machine->succeed("send-message");

    $machine->succeed('prosodyctl deluser cthon98@example.com');
    $machine->succeed('prosodyctl deluser azurediamond@example.com');
  '';
}
```
