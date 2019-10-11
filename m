From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Fri, 11 Oct 2019 11:00:55 +0000
Message-ID: <70352.c541018569@nixpkgs.nixlore.dev>
In-Reply-To: <70352@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#issuecomment-541018569
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I can not stress this enough: nixos already ships machinectl, nspawn & machined by default.

Because they are useful even without systemd-importd. E.g. `nixos-container` uses them. Also, the bloat doesn't come from those programs but from dependencies like `gnupg`.

> isn't the gnupg build here build without guiSupport, so the x11 dependency would go away?

Using `guiSupport = false` is actually likely to lead to an *increase* in system closure size, because many users will end up with 2 builds of `gnupg` in their closure.

It would be better if `pinentry` was architected like `systemd-ask-password`, which doesn't require programs to have a direct dependency on some GUI components to show a password prompt.
