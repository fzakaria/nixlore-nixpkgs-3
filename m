From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mediawiki: init service to replace httpd subservice
Date: Sun, 23 Jun 2019 15:17:04 +0000
Message-ID: <62748.c504761155@nixpkgs.nixlore.dev>
In-Reply-To: <62748@nixpkgs.nixlore.dev>
References: <62748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62748#issuecomment-504761155
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks great from here - thanks for doing this integration - will make life easier in the long run.

Just one issue (which is probably just something that should be documented...)

I don't seem to be able to use the maintenance scripts. Maybe I need to specify more than just php and mediawiki in order for it to resolve the include in the default LocalSettings.php.

It contains:
```
<?php
  return require(getenv('MEDIAWIKI_CONFIG'));
?>
```
```
[root@evil:/etc/nixos]# nix-shell -p php mediawiki -I nixpkgs=/root/projects/nixpkgs/
these paths will be fetched (1.30 MiB download, 8.64 MiB unpacked):
  /nix/store/0iiazg67ib2v51h8j1ri279zrscs2ff4-php-7.2.19-dev
  /nix/store/23r0nak96l96ziyilisf4sll8c4bff2r-brotli-1.0.7
  /nix/store/agwiw8h1czv3jdmqcl6q559i48a709ip-openldap-2.4.47-dev
  /nix/store/aza0g3xx6mz0cf7ck0azck0ayfavjfin-apr-1.6.5-dev
  /nix/store/bvhqvwd0744apm57pdbrkix2nhwn22qg-db-5.3.28-dev
  /nix/store/c1cr6g3775d7xv1hkn8q67sw6wfbgnj4-glibc-iconv-2.27
  /nix/store/inxvy25xzk85sqpb709vbpq9c3hvq6fl-apache-httpd-2.4.39-dev
  /nix/store/jhipckj56csw6zpyddrj7m8wg6j4hz28-db-5.3.28-bin
  /nix/store/kkgaacwwijvyslqgchvf72im58rm4f18-apr-util-1.6.1-dev
  /nix/store/lz479anfpnn8jq9q3z9g23mzlrc32ffi-pcre-8.43-bin
  /nix/store/qbvfwwjkaacaqb28ff0rlb9wks9d534g-expat-2.2.6-dev
  /nix/store/vhbm21ns6drmg9xgcpaqlfw88gxhw2rg-pcre-8.43-dev
copying path '/nix/store/aza0g3xx6mz0cf7ck0azck0ayfavjfin-apr-1.6.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/23r0nak96l96ziyilisf4sll8c4bff2r-brotli-1.0.7' from 'https://cache.nixos.org'...
copying path '/nix/store/jhipckj56csw6zpyddrj7m8wg6j4hz28-db-5.3.28-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/qbvfwwjkaacaqb28ff0rlb9wks9d534g-expat-2.2.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bvhqvwd0744apm57pdbrkix2nhwn22qg-db-5.3.28-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/c1cr6g3775d7xv1hkn8q67sw6wfbgnj4-glibc-iconv-2.27' from 'https://cache.nixos.org'...
copying path '/nix/store/agwiw8h1czv3jdmqcl6q559i48a709ip-openldap-2.4.47-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lz479anfpnn8jq9q3z9g23mzlrc32ffi-pcre-8.43-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/kkgaacwwijvyslqgchvf72im58rm4f18-apr-util-1.6.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/vhbm21ns6drmg9xgcpaqlfw88gxhw2rg-pcre-8.43-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/inxvy25xzk85sqpb709vbpq9c3hvq6fl-apache-httpd-2.4.39-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0iiazg67ib2v51h8j1ri279zrscs2ff4-php-7.2.19-dev' from 'https://cache.nixos.org'...

[nix-shell:/etc/nixos]# php /nix/store/6bsmynpxhaml27bgrg2850856hrywdw1-mediawiki-full-1.32.2/share/mediawiki/maintenance/removeUnusedAccounts.php
Warning: require(): Filename cannot be empty in /nix/store/6bsmynpxhaml27bgrg2850856hrywdw1-mediawiki-full-1.32.2/share/mediawiki/LocalSettings.php on line 2
Fatal error: require(): Failed opening required '' (include_path='/nix/store/6bsmynpxhaml27bgrg2850856hrywdw1-mediawiki-full-1.32.2/share/mediawiki/vendor/pear/console_getopt:/nix/store/6bsmy
npxhaml27bgrg2850856hrywdw1-mediawiki-full-1.32.2/share/mediawiki/vendor/pear/mail:/nix/store/6bsmynpxhaml27bgrg2850856hrywdw1-mediawiki-full-1.32.2/share/mediawiki/vendor/pear/mail_mime:/nix
/store/6bsmynpxhaml27bgrg2850856hrywdw1-mediawiki-full-1.32.2/share/mediawiki/vendor/pear/net_smtp:/nix/store/6bsmynpxhaml27bgrg2850856hrywdw1-mediawiki-full-1.32.2/share/mediawiki/vendor/pea
r/net_socket:/nix/store/6bsmynpxhaml27bgrg2850856hrywdw1-mediawiki-full-1.32.2/share/mediawiki/vendor/pear/pear-core-minimal/src:/nix/store/6bsmynpxhaml27bgrg2850856hrywdw1-mediawiki-full-1.3
2.2/share/mediawiki/vendor/pear/pear_exception:.:/nix/store/b4bq1q3gq4dgyhdccbfmvm6a9jzk0rzg-php-7.2.19/lib/php') in /nix/store/6bsmynpxhaml27bgrg2850856hrywdw1-mediawiki-full-1.32.2/share/me
diawiki/LocalSettings.php on line 2
```
