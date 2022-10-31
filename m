From: "sheldonneuberger-sc" <sheldonneuberger-sc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macOS libSystem and other libraries haven't been updated since macOS Sierra
Date: Mon, 31 Oct 2022 18:14:34 +0000
Message-ID: <86299.c1297482053@nixpkgs.nixlore.dev>
In-Reply-To: <86299@nixpkgs.nixlore.dev>
References: <86299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86299#issuecomment-1297482053
X-GitHub-Login: sheldonneuberger-sc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that this is caused by this issue. Plus the fact that somehow the CC wrapper is adding --min-macos-version=10.12 on Daring systems

If you run `unset MACOSX_DEPLOYMENT_TARGET` (you can put it in shellHook if you have a shell.nix), it should fix this issue, but you'll still need to compile against a new xcode instead of the CC inside the nix shell.
