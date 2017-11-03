From: "jbboehr" <jbboehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: php-mysqli fails to configure with client from mysql57, no mysqlnd option
Date: Fri, 03 Nov 2017 00:51:45 +0000
Message-ID: <31167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31167
X-GitHub-Login: jbboehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to use PHP with MySQL (a pretty standard setup) and experiencing some issues. I apologize in advance if any of this is caused by my setup. In order of importance:

1) Compilation fails when attempting to compile using the client from mysql57 (mysqlclient_r fails to link - it appears to have been removed as supposedly the main library is now thread-safe). I took a look at the config.m4 for mysqli and it appears that it should only use mysqlclient_r when ZTS is enabled, however the error still occurs when disabling ZTS (`config.php.zts = false`).
2) There is no option to use PHP's mysqlnd which would work around the configure issue above. mysqlnd is the driver used by Debian's mysqli package (if that is of interest), and the one I'm currently using, so that would be preferable to me.
3) When I tried to recompile PHP with the alternative mysql client, the ldap library could not be found.
4) I can't seem to use MySQL 5.7 (#24400), so at the moment I'm using the client from mysql55 with MariaDB.
5) I would just change the flags with `overrideAttrs`, but it's not obvious if this is possible due to the use of `composableDerivation` as I'm a nix newbie.
6) mysqli is compiled statically into PHP meaning all of PHP must be recompiled to switch. This is not a huge issue and I don't think there's really any way around it outside of splitting the source package, but it is annoying.

### Steps to reproduce

Sample from my custom nix channel I've been working on. This one fails to link to mysqlclient_r (it no longer exists). It also fails without the zts config option. It was also failing to find the ldap library.

```nix
{
    php70 = pkgs.php70.override {
         config = { php = { zts = false; }; };
         mysql = pkgs.mysql57;
    };
}
```

## Technical details

* System: Ubuntu 16.04.3 LTS, deploying using nixops to NixOS in Virtualbox
* Nix version: 1.11.15
* Nixpkgs version: 18.03pre117581.9b177399c4
* Sandboxing enabled: No

## Proposal

I'd like to add an option `config.php.mysqlnd` which would cause mysql, mysqli, and pdo_mysql to use PHP's native MySQL driver, if they are enabled by their respective options. Personally, I would make it the default option (assuming it works fine with MariaDB), although I'll assume it should be off by default. I will put together a PR prototype if no one has any suggestions/etc.

Alternatively, we could add individual options for each extension, but I don't see that as necessary.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31167
