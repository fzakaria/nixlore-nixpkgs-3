From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing PHP extensions in httpd module
Date: Thu, 16 Apr 2020 19:56:16 +0000
Message-ID: <85401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85401
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I enable PHP in httpd using `services.httpd.enablePHP = true`, the file
```php
<?php
var_dump(get_loaded_extensions());
```
when visited can only see 11 extensions
```php
array(11) { [0]=> string(4) "Core" [1]=> string(4) "date" [2]=> string(6) "libxml" [3]=> string(4) "pcre" [4]=> string(4) "hash" [5]=> string(3) "SPL" [6]=> string(8) "standard" [7]=> string(10) "Reflection" [8]=> string(4) "Phar" [9]=> string(3) "xml" [10]=> string(14) "apache2handler" } 
```
instead of the 52 I get when I run it through php CLI command.

**To Reproduce**
A failing NixOS test: https://github.com/NixOS/nixpkgs/pull/85402

**Additional context**
Likely caused by the great refactor: https://github.com/NixOS/nixpkgs/pull/83896

**Notify maintainers**
@etu, @talyz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85401
