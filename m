From: "yesbox" <yesbox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] NixOS/zabbix-{server,agent}: 1.8 -> 3.4 wip
Date: Sun, 16 Sep 2018 19:58:08 +0000
Message-ID: <31123.c421822631@nixpkgs.nixlore.dev>
In-Reply-To: <31123@nixpkgs.nixlore.dev>
References: <31123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31123#issuecomment-421822631
X-GitHub-Login: yesbox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Zabbix web service (nixos/modules/services/web-servers/apache-httpd/zabbix.nix) is currently broken. It seems the old Zabbix server isn't PHP 7 compatible and so it doesn't serve anything. Maybe for the better, I would be very surprised if it isn't full of known vulnerabilities.

> [php7:error] PHP Fatal error:  'break' not in the 'loop' or 'switch' context in /nix/store/hzr8p3xifm4912f3h89qppkcp61kdrgw-zabbix-1.8.22/share/zabbix/php/include/maps.inc.php on line 126
