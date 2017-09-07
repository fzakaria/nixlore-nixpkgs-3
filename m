From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.mysqlBackup: Backup job might break due to garbage collection
Date: Thu, 07 Sep 2017 10:53:46 +0000
Message-ID: <29031.c327765542@nixpkgs.nixlore.dev>
In-Reply-To: <29031@nixpkgs.nixlore.dev>
References: <29031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29031#issuecomment-327765542
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fadenb not yet. ☹️ As shown in #24728, the MySQL commands needed to set up socket auth are trivial, and I'm running it the way I showed there with a permission-reduced user successfully for a month now - with manually setting this up, though. The problem is doing this automatically.

There are two ways to get this set up automatically: Either through doing some MySQL bash script hackery [like the wordpress module is doing](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/apache-httpd/wordpress.nix#L266), as well as some other modules, or making that unnecessary by providing proper NixOS options infrastructure to set up MySQL users, and therefore fixing https://github.com/NixOS/nixpkgs/pull/6963 . Sadly, the current options of the MySQL module are useless for the backup script case as well.

The latter is the route I'd want to go, ditching the problem of password handling by making socket auth the default for all users created through some `mysql.users` option. But I'm unsure how to solve this problem brought up by copumpkin:

> Is there some way to make it clear to users that it won't delete databases? I could see it being both > scary (you'll delete my data) and counterintuitive (why doesn't my database list match my configuration.nix?)

What do you think?
