From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mediawiki: init service to replace httpd subservice
Date: Sun, 23 Jun 2019 17:56:43 +0000
Message-ID: <62748.c504773502@nixpkgs.nixlore.dev>
In-Reply-To: <62748@nixpkgs.nixlore.dev>
References: <62748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62748#issuecomment-504773502
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, if we can export MEDIAWIKI_CONFIG into a shell automatically somehow, it will work.

I can get it to function like so:
```
[root@evil:/nix/store]# nix-shell -p php

[nix-shell:/nix/store]# sudo -u mediawiki MEDIAWIKI_CONFIG=/nix/store/wbsb7plrqqgbsa38b73dc5icxy3n0ifw-LocalSettings.php php /nix/store/1hlhp60kh726g0frqh9pvjjy3mp17kjn-mediawiki-1.32.2/share/mediawiki/maintenance/removeUnusedAccounts.php
Remove unused accounts

Checking for unused user accounts...
...found 0.
```
