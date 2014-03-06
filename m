From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Submit/php fpm
Date: Thu, 06 Mar 2014 22:36:20 +0000
Message-ID: <487.c36946410@nixpkgs.nixlore.dev>
In-Reply-To: <487@nixpkgs.nixlore.dev>
References: <487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487#issuecomment-36946410
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course here are differences, but they are small. The minor version gets updated more regularly. That's why "5.2.x" gets mapped to 5.2.latest.

For those who want to adopt the code to make it follow master style:
php_with_id and system_fpm_config code can be moved to nixos/modules/\* somewhere.
php_with_id adds an id attr identifying the php (all php's having same id will have same php-fpm manager assigned) - system_fpm_config was meant to abstract over php 5.2 and 5.3(+) differences.
Thus this file defines kind of function you pass the pools config as argument. And it returns  config.\* values defining the fpm pool services (systemd.sockets and systemd.services). 
There is yet another change I made: I allow php.(xdebug|xcache|apc) so that each php version builds its own xcache/xdebug/apc version - however I only tested xdebug.

The next important change is that I have a preBuild sed command forcing a sendmail path which makes mail() just work.

In this particular PHP case almost everything is shared for all versions.

To make it comply with master I would either have to duplicate much code or create new "build-php" functions. I don't see any benefit in doing at the moment. I don't mind anybody else doing it though. I don't have much time at the moment.
