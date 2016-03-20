From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] php security updates (5.5.32 -> 5.5.33, 5.6.18 -> 5.6.19) (15.09 backport)
Date: Sun, 20 Mar 2016 10:28:34 +0000
Message-ID: <14073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14073
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please note this _fails_ a local `nox-review` build, but the existing 15.09 head fails on the same package for me anyway, so I'm assuming this doesn't introduce any new breakage.

FYI existing failure is

```
configure: error: '/nix/store/x39gn9mvi69d8xkbrhz0vwvnbk8zhfqp-php-5.6.18/bin/php-config --includes' reports '-I/nix/store/x39gn9mvi69d8xkbrhz0vwvnbk8zhfqp-php-5.6.18/include/php -I/nix/store/x39gn9mvi69d8xkbrhz0vwvnbk8zhfqp-php-5.6.18/include/php/main -I/nix/store/x39gn9mvi69d8xkbrhz0vwvnbk8zhfqp-php-5.6.18/include/php/TSRM -I/nix/store/x39gn9mvi69d8xkbrhz0vwvnbk8zhfqp-php-5.6.18/include/php/Zend -I/nix/store/x39gn9mvi69d8xkbrhz0vwvnbk8zhfqp-php-5.6.18/include/php/ext -I/nix/store/x39gn9mvi69d8xkbrhz0vwvnbk8zhfqp-php-5.6.18/include/php/ext/date/lib' but zend.h can't be included from there
builder for ‘/nix/store/sjjazkxjbslr1x93dfd42cfcssawg56l-xapian-bindings-1.0.23.drv’ failed with exit code 1
error: build of ‘/nix/store/sjjazkxjbslr1x93dfd42cfcssawg56l-xapian-bindings-1.0.23.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14073
base-commit: 7664d23f4564352656fe8a2ad27ebc64b096eb1f
