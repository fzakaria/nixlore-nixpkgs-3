From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MySQL Service breaks on 5.7 due to `unknown variable 'pid-file`
Date: Mon, 17 Dec 2018 23:52:02 +0000
Message-ID: <25418.c448043374@nixpkgs.nixlore.dev>
In-Reply-To: <25418@nixpkgs.nixlore.dev>
References: <25418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25418#issuecomment-448043374
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mysql55` works on 18.09 but `mysql59` does not with the same pid file error. 21e9c35f5f0b3bb48bafe44f69ae6e14670c1633 does indeed fix the issue on master.

Backported to 18.09 and verified by running the NixOS test with MariaDB, `mysql55` and `mysql57`.
