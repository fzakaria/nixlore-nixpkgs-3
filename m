From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: TPM and debug shell
Date: Tue, 11 Apr 2017 09:54:19 +0000
Message-ID: <24499.c293209269@nixpkgs.nixlore.dev>
In-Reply-To: <24499@nixpkgs.nixlore.dev>
References: <24499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24499#issuecomment-293209269
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Adding `bashInteractive` increases systemd's closure size, which is undesirable given the number of packages that depend (indirectly) on systemd.

* I'm not sure it's very useful to enable an untested feature. Also, wouldn't TPM require support from lots of other parts in the stack? (E.g. boot loader, kernel, etc.) So just enabling it in systemd won't do very much.

Since this PR is for the staging branch, it's not a problem if it causes lots of rebuilds btw.
