From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow nixos-rebuild without NIX_REMOTE=daemon
Date: Tue, 01 Dec 2015 13:42:13 +0000
Message-ID: <11384.c160973602@nixpkgs.nixlore.dev>
In-Reply-To: <11384@nixpkgs.nixlore.dev>
References: <11384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11384#issuecomment-160973602
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@viric with `NIX_REMOTE=` it will stay empty, and with my code it will work as expected, empty remote.

If one doesn't have it unset, it will set `nix-daemon` by default. To unset a variable in bash: `unset NIX_REMOTE`.

The `-v VAR` check is different from `-n $VAR` in that -n checks if it's non-empty, regardless of it being set or not. While -v only checks for set variable and it's true even if it's empty.
