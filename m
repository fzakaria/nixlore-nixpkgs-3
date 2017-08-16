From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: php package pulls in apache dependency
Date: Wed, 16 Aug 2017 11:44:06 +0000
Message-ID: <28312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28312
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using the `phpfpm` service for use with nginx, it pulls in `php` which in turn pulls in `apache` and `apache-dev`. This is wholly unnecessary for the operation of phpfpm.

The culprit is this line in `/nix/store/6y6zxcj8ps4273s77c2z2g3zblrxfasm-php-7.1.5/include/php/main/build-defs.h`:

```
#define PHP_INSTALL_IT          "$(mkinstalldirs) '/nix/store/6y6zxcj8ps4273s77c2z2g3zblrxfasm-php-7.1.5/modules' &&   
              $(mkinstalldirs) '$(INSTALL_ROOT)/nix/store/k6gqdllpsvj1h7i9hj903di61ggkzc8g-apache-httpd-2.4.25/conf' &&        
          /nix/store/85x2nk3klnwb6gr9p1him18ds1pf4sqj-apache-httpd-2.4.25-dev/bin/apxs -S LIBEXECDIR='/nix/store/6y6zxcj8ps4273s77c2z2g3zblrxfasm-php-7.1.5/modules'           

-S SYSCONFDIR='$(INSTALL_ROOT)/nix/store/k6gqdllpsvj1h7i9hj903di61ggkzc8g-apache-httpd-2.4.25/conf'           

^^^^ this setting here

             -i -a -n php7 libphp7.la"
```

I don't know enough about PHP to know if this should be there or not, but in any case it is the only reference to it. It seems that elsewhere on the web that `SYSCONFDIR` is set to `/etc/php`…

## Technical details

* System: NixOS: 17.03.1463.81fceb2554 (Gorilla)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28312
