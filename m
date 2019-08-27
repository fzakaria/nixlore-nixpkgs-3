From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mod_wsgi: allow building this module with python 2.x and 3.x
Date: Tue, 27 Aug 2019 12:32:03 +0000
Message-ID: <67565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67565
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default version of `mod_wsgi` remains unchanged. Use the Python3 Apache modules in NixOS as follows:

~~~
services.httpd.extraModules = [
  { name = "wsgi"; path = "${pkgs.apacheHttpdPackages.mod_wsgi3}/modules/mod_wsgi.so"; } 
];
~~~

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67565
base-commit: 5b1522155d90643455e0aa1c096586ed3b3cee72
