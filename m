From: "dalaing" <dalaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The piwik documentation for setting up the database don't work for any mysql packages in nixpkgs.
Date: Mon, 31 Jul 2017 05:08:28 +0000
Message-ID: <27703.c318969074@nixpkgs.nixlore.dev>
In-Reply-To: <27703@nixpkgs.nixlore.dev>
References: <27703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27703#issuecomment-318969074
X-GitHub-Login: dalaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, these are chunks of setup code that work for different DBs:

```
package = pkgs.mariadb;
initialScript = pkgs.writeText "piwik-sql-init" ''
  INSTALL PLUGIN unix_socket SONAME 'auth_socket';
  CREATE DATABASE piwik;
  CREATE USER 'piwik'@'localhost' IDENTIFIED WITH unix_socket;
  GRANT ALL PRIVILEGES ON piwik.* TO 'piwik'@'localhost';
  '';
```

```
package = pkgs.mysql55;
initialScript = pkgs.writeText "piwik-sql-init" ''
  INSTALL PLUGIN auth_socket SONAME 'auth_socket.so';
  CREATE DATABASE piwik;
  CREATE USER 'piwik'@'localhost' IDENTIFIED WITH auth_socket;
  GRANT ALL PRIVILEGES ON piwik.* TO 'piwik'@'localhost';
  '';
```

I can PR a change to the docs in a few days time, but I figured I'd put them here in case I forget or in case someone needs this between now and then.
