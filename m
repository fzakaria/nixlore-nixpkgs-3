From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE wallet crashes on start (plasma5)
Date: Wed, 08 Apr 2020 20:28:33 +0000
Message-ID: <77290.c611176876@nixpkgs.nixlore.dev>
In-Reply-To: <77290@nixpkgs.nixlore.dev>
References: <77290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77290#issuecomment-611176876
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mm, it seems like it's still happening for me.
> 
> Just to be sure, here the steps I've taken to verify:
> 
> * Clone your nixpkgs at branch fix-77290 ([40deb26](https://github.com/NixOS/nixpkgs/commit/40deb26f3f3d95daf5b047c71a6242bfdeac2fbe))
> * Use the configuration listed below to build a vm with `nixos-rebuild -I nixpkgs=/the/local/copy/of/fixed/nixpkgs -I nixos-config=configuration.nix build-vm`
> * After the build, copy `result/bin/run-nixos-testing-vm` to the working directory and change the max memory from `384` to `2048`, change the max processor cores from `1` to `4` (otherwise it's too slow to work with)
> * Start the VM, login (see default password in config) and check `journalctrl -p warn`
> * The error `kwalletd5-wrap dumped core` is still visible in the log
> 
> The used configuration
> Just as a sidenote, on my own system this is an issue because some applications immediately need the wallet to be unlocked. Of course, because the set of applications in the VM is limited (on purpose), it doesn't show the kwallet login screen immediately. However, I'm fairly certain it will show if I'd start a system that needs the keychain unlocked.

Thanks for testing! I think the issue is fixed in https://github.com/NixOS/nixpkgs/commit/8021f0a4a54b03bc9cd1f4c1d40e00fa28ec6ad9. If you could try that out it would be greatly appreciated.
