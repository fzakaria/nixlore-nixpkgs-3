From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: php: include opcache module
Date: Thu, 18 Feb 2016 21:00:22 +0000
Message-ID: <13105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13105
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/php/default.nix

./configure --enable-opcache

maybe include APCu to be compatible with APC like

```
# https://pecl.php.net/package/APCu
yes '' | /usr/local/php56/bin/pecl -C /etc/php56/pear.conf install APCu-4.0.10
echo "extension=apcu.so" >> /etc/php56/conf.d/apcu.ini
```

should be easy, i will do that if no one is faster :D

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13105
