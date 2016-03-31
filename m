From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libphp5.so fails to load into httpd
Date: Thu, 31 Mar 2016 21:49:23 +0000
Message-ID: <14351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14351
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After upgrading my nixpkgs from the `release-15.09` branch to the `release-16.03` branch my wordpress enabled apache server crashes with the following error message:

```
httpd: Syntax error on line 68 of 
  /nix/store/zjm2gpn8jfhamh0bjkny4nx7nhhaw40k-httpd.conf: 
  Cannot load 
  /nix/store/x9qa02rm32nsk0c2v9asxmvnpl6w3czb-php-5.6.19/modules/libphp5.so 
  into server: 
  /nix/store/x9qa02rm32nsk0c2v9asxmvnpl6w3czb-php-5.6.19/modules/libphp5.so: 
  symbol mysql_stmt_fetch, version libmysqlclient_16 
  not defined in file libmysqlclient.so.18 with link time reference
```

Line 68 of `httpd.conf`:

```
LoadModule php5_module /nix/store/x9qa02rm32nsk0c2v9asxmvnpl6w3czb-php-5.6.19/modules/libphp5.so
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14351
