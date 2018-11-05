From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bootstrap tools broken on macOS 10.14 Mojave - fork() issue
Date: Mon, 05 Nov 2018 10:10:40 +0000
Message-ID: <44160.c435821306@nixpkgs.nixlore.dev>
In-Reply-To: <44160@nixpkgs.nixlore.dev>
References: <44160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44160#issuecomment-435821306
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer  & @LnL7 I still observe this issue on master for the last 3-5 days. This time on nix-daemon side on a darwin multi-user installation. My `system.log` says:
```
nix-daemon[38220]: objc[38220]: +[__NSPlaceholderArray initialize] may have been in progress in another thread when fork() was called. We cannot safely call it or ignore it in the fork() child process. Crashing instead. Set a breakpoint on objc_initializeAfterForkError to debug.
```
