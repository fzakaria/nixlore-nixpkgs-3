From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tt-rss service: init at 16.3
Date: Sun, 19 Jun 2016 08:00:16 +0000
Message-ID: <16132.c226984811@nixpkgs.nixlore.dev>
In-Reply-To: <16132@nixpkgs.nixlore.dev>
References: <16132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16132#issuecomment-226984811
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running this personally now, and it seems to work fine so far.  I had to fix one important issue though:
``` php
define('SINGLE_USER_MODE', '${boolToString cfg.singleUserMode}');
```
Do not quote booleans in PHP.  This unintentionally disables authentication because PHP treats `'false'` as true...
```
$ echo '<?php if ("false") { echo("then branch\n"); } else { echo("else branch\n"); }' | nix-shell -p php --run php
then branch
```
