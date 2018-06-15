From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage-run: init
Date: Fri, 15 Jun 2018 08:48:40 +0000
Message-ID: <41762.c397556294@nixpkgs.nixlore.dev>
In-Reply-To: <41762@nixpkgs.nixlore.dev>
References: <41762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41762#issuecomment-397556294
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill Thanks for testing! I mostly ran the Patchwork, Patchbay, and HexoEditor AppImages (and Subsurface didn't work) with it.

## Cutter

This error is because Python uses `PATH` to determine `sys.executable`. In our case, it will return an empty string, which causes the current directory to be opened.

This can be fixed by `export PATH="$PATH:$PWD/usr/bin"` just before executing AppRun.
I don't know if this is the AppImages task, or mine, but since this is a compatibility hack anyway... I'll just set it.
