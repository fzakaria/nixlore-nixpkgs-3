From: "lightbulbjim" <lightbulbjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam-run-native: Add gtk3
Date: Tue, 07 May 2019 06:07:18 +0000
Message-ID: <50508.c489921439@nixpkgs.nixlore.dev>
In-Reply-To: <50508@nixpkgs.nixlore.dev>
References: <50508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50508#issuecomment-489921439
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds ok for me but I'm not able to run the game as it's looking for `libatk-bridge`. This is included in the bundled Steam runtime but not in the list of native dependencies:

```
[nix-shell:~/.cache/nix-review/pr-50508-1]$ results/steam-run-native/bin/steam-run ~/.local/share/Steam/steamapps/common/The\ Curious\ Expedition/The\ Curious\ Expedition 
/home/chris/.local/share/Steam/steamapps/common/The Curious Expedition/The Curious Expedition: error while loading shared libraries: libatk-bridge-2.0.so.0: cannot open shared object file: No such file or directory
```

Adding `at-spi2-atk` to `multiPkgs` fixes it, and the game then runs. Can you confirm?
