From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: add policy routing config flag
Date: Sun, 01 Mar 2020 19:01:03 +0000
Message-ID: <81415.c593132207@nixpkgs.nixlore.dev>
In-Reply-To: <81415@nixpkgs.nixlore.dev>
References: <81415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81415#issuecomment-593132207
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently testing #81405 with this PR. It doesn't work... Though:

> depends on: `CONFIG_IP_ADVANCED_ROUTER`

 * https://cateee.net/lkddb/web-lkddb/IP_MULTIPLE_TABLES.html

```
[samueldr@aarch64:~]$ zgrep 'IP_ADVANCED_ROUTER' /proc/config.gz 
# CONFIG_IP_ADVANCED_ROUTER is not set
```

I'm waiting on a new build+test with that set.
