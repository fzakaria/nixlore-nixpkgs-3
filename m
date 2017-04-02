From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwallet: support GPG-encrypted wallets
Date: Sun, 02 Apr 2017 02:11:09 +0000
Message-ID: <23622.c290959857@nixpkgs.nixlore.dev>
In-Reply-To: <23622@nixpkgs.nixlore.dev>
References: <23622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23622#issuecomment-290959857
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me :smile:.
I can't verify all 151 rebuilds (would take a bit too long... :D) but I assume it's pretty unlikely that it would break anything.

Note (Edited): I actually verified the first 98 packages (they all succeeded). `kdevelop` is actually broken on master (i.e. it's not related to this commit) - @ambrop72 could you have a look?

@joachifm could you please merge this if it looks ok to you as well?

> [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`

That command only works as expected if you didn't already commit your changes (i.e. it works on the changes you can see with `git diff`). If you've already committed the changes you should e.g. run `nix-shell -p nox --run "nox-review wip --against HEAD~"` or `nix-shell -p nox --run "nox-review pr 23622"` :wink:. But you don't have to run this in this case as it takes way too long.
