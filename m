From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "sudo modprobe" fails on NixOS, wrongly tries to access /lib/modules
Date: Sun, 04 Jan 2015 18:51:56 +0000
Message-ID: <5492.c68643898@nixpkgs.nixlore.dev>
In-Reply-To: <5492@nixpkgs.nixlore.dev>
References: <5492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5492#issuecomment-68643898
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very likely.

I guess if `$MODULE_DIR` is moved to `sessionVariables` the wrapper will not be needed any more (and systemd units have `MODULE_DIR` set explicitly anyway).
