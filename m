From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.12.4-P1 -> 9.14.2
Date: Mon, 10 Jun 2019 22:24:03 +0000
Message-ID: <61619.c500616820@nixpkgs.nixlore.dev>
In-Reply-To: <61619@nixpkgs.nixlore.dev>
References: <61619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61619#issuecomment-500616820
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encountered the issue of bind.service not starting today. Nothing helpful from systemd logs, as the command to generate the rndc.key is piped to /dev/null on stderr.

Removing that, I saw the following error:
```bash
# /nix/store/hjz9av8c209pm0nirbim1ylpjfpmdyjl-bind-9.14.2/sbin/rndc-confgen -r /dev/urandom -c /etc/bind/rndc.key -u named -a -A hmac
rndc-confgen: The -r option has been deprecated.
```

Removing the `-r` flag fixes the command, as the deprecation is hard. I will rebuild and test, and push a PR if it all goes well.
