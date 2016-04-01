From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Xapian: Remove 1.0, Upgrade 1.2, and pin bindings to php 5.6
Date: Fri, 01 Apr 2016 00:07:17 +0000
Message-ID: <14350.c204181159@nixpkgs.nixlore.dev>
In-Reply-To: <14350@nixpkgs.nixlore.dev>
References: <14350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14350#issuecomment-204181159
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing I'm able to come up with is that `php_config.h` erronously defines the symbol `HAVE_UNIX_H` to indicate the presence of `<unix.h>`, which the PHP configure script states is required for some stuff on QNX. Best I can tell, `<unix.h>` is not a thing on Linux or BSD.
