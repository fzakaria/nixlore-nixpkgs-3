From: "krisajenkins" <krisajenkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Postgis extension to Postgres doesn't work.
Date: Wed, 28 Jan 2015 09:52:28 +0000
Message-ID: <6021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6021
X-GitHub-Login: krisajenkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Despite issue #3389 being closed, postgis doesn't seem to work for me. With this stanza in `/etc/nixos/configuration.nix`:

``` nix
  services.postgresql = {
    enable = true;
    package = pkgs.postgresql94;
    dataDir = "/data/postgresql";
    extraPlugins = [ pkgs.postgis.v_1_5_8 ];
  };
```

...I get postgres 9.4, as expected, but no postgis extension. 

In a perfect world, I'd be able to install PostGIS 2.1.5 (PostGIS 2 is nearing its third birthday now), and I'd be able to install it with Nix on OSX too (ie., not just as part of a Nixos service).

Can anyone help? @ocharles maybe?

I've tried fixing it myself, but this is beyond my nix-fu. I'm happy to do whatever legwork my skill level can include. :-)

For the diagnostic record, `SELECT * FROM pg_available_extensions` doesn't list PostGIS as available, and `CREATE EXTENSION postgis` fails with:

```
ERROR:  could not open extension control file "/nix/store/ycr025z3w42yawyjs4zr3w6gb0ng6gvc-postgresql-and-plugins-9.4beta3/share/extension/postgis.control": No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6021
