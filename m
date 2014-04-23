From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MediaWiki fails to initialize the database
Date: Wed, 23 Apr 2014 20:35:13 +0000
Message-ID: <2366.c41211188@nixpkgs.nixlore.dev>
In-Reply-To: <2366@nixpkgs.nixlore.dev>
References: <2366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2366#issuecomment-41211188
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qknight noted on IRC that if you create a user account for "mediawiki" the sql part of the startup script runs successfully, but not the update.php script:

```
mediawiki@mw:~]$ /nix/store/rrffgbc736svr3kp2v0gv0844ha223m1-mediawiki_startup.sh
MediaWiki 1.20.8 Updater

Going to run database updates for mediawiki
Depending on the size of your database this may take a while!
Abort with control-c in the next five seconds (skip this countdown with --quick) ... 0
Creating sequence logging_log_id_seq
Creating sequence page_restrictions_pr_id_seq
Creating sequence filearchive_fa_id_seq
Fatal error: Call to a member function defaultValue() on a non-object in /nix/store/53hikqiih6zi6r855rm94z7kawclgw2x-mediawiki-1.20.8/includes/installer/PostgresUpdater.php on line 570
```
