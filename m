From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/phpfpm: module cleanup
Date: Sat, 02 Nov 2019 20:24:36 +0000
Message-ID: <65706.c549077995@nixpkgs.nixlore.dev>
In-Reply-To: <65706@nixpkgs.nixlore.dev>
References: <65706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65706#issuecomment-549077995
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this probably needed release notes, since the user and group options are required now. I wonder what I should set these options to?

The `user` option was required before this change. The difference now is a `nixos-rebuild` error, as opposed to a runtime error.

https://www.php.net/manual/en/install.fpm.configuration.php
>  user string
Unix user of FPM processes. This option is mandatory.

I agree that more documentation is better. There are more changes coming to this module in the near future. When those changes occur I will revisit the existing documentation for this module.

Thanks @grahamc!
