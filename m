From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: only enable the service if needed
Date: Wed, 28 Sep 2016 15:18:41 +0000
Message-ID: <19038.c250199118@nixpkgs.nixlore.dev>
In-Reply-To: <19038@nixpkgs.nixlore.dev>
References: <19038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19038#issuecomment-250199118
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can check the kernel compile options like this:
`${pkgs.gzip}/bin/zgrep "CONFIG_AUDIT=n" /proc/config.gz 2> /dev/null && exit 0`
It needs `CONFIG_IKCONFIG_PROC=y` which is enabled on NixOS per default. Otherwise it should do nothing.

@peterhoeg 
I think checking PATH will only increase false positives. And it cannot be done in the same script because the service has (and needs) `path = [ pkgs.audit ];`
