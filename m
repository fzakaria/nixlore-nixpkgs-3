From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux config: Set TCP_CONG_CUBIC=yes to restore the default
Date: Mon, 02 Mar 2020 21:46:03 +0000
Message-ID: <81500.c593639486@nixpkgs.nixlore.dev>
In-Reply-To: <81500@nixpkgs.nixlore.dev>
References: <81500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81500#issuecomment-593639486
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you want to set `DEFAULT_CUBIC` instead since we dont care if it is builtin or module.

No, that wasn't my intention but I didn't check if that would work as well (i.e. automatically load the module - this might not work and especially at early boot it wouldn't). The upstream default is `TCP_CONG_CUBIC=y` (via `CONFIG_TCP_CONG_ADVANCED=y` on x86_64) which automatically propagates `DEFAULT_CUBIC=y` and `DEFAULT_TCP_CONG="cubic"` (and this is e.g. also what Debian and Ubuntu do). Additionally I don't see a real advantage of using a module here (since we'd have to always load it anyway).
