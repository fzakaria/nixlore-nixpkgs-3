From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable channel vanished
Date: Sat, 24 Sep 2016 22:39:09 +0000
Message-ID: <18914.c249391480@nixpkgs.nixlore.dev>
In-Reply-To: <18914@nixpkgs.nixlore.dev>
References: <18914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18914#issuecomment-249391480
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the _channel symlink_ to the latest `unstable` release is gone, it also seems that the actual `unstable` release that was created at `2016-09-23` is gone from the release folder, can only see an earlier release that was created at `2016-09-21`. 

Also seeing a deadlock error on hydra for trunk-combined: 

```
DBIx::Class::Storage::DBI::_dbh_execute(): DBI Exception: DBD::Pg::st execute failed: ERROR:  deadlock detected
DETAIL:  Process 19543 waits for ShareLock on transaction 20589107; blocked by process 10826.
Process 10826 waits for ShareLock on transaction 20589096; blocked by process 19543.
HINT:  See server log for query details.
```

Maybe the latest release was removed accidentally and the channel symlink couldn't be created?

cc @edolstra
