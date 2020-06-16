From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] nixos/systemd-boot: boot counting and automatic fallback
Date: Tue, 16 Jun 2020 06:07:57 +0000
Message-ID: <84204.c644551856@nixpkgs.nixlore.dev>
In-Reply-To: <84204@nixpkgs.nixlore.dev>
References: <84204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84204#issuecomment-644551856
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've resolved the earlier issue with the `default` selection to my satisfaction.  To review, the problem is that systemd will always select an entry matching `default` set in `loader.conf`, even if that entry didn't have any tries left.  Since we currently set `default` to only match a single entry, it would never fallback to any other entry.

My fix was this: instead of setting (for example) `default nixos-generation-15`, we now set `default nixos-generation-*`, and rely on the systemd-boot's lexicographic ordering of the entry filenames to ensure we actually default to the proper entry.  This way, if the default boot entry has no tries left, there could still be another entry matching `nixos-generation-*` which systemd-boot could try instead.

Since the proper default generation might not be the highest numbered generation, I've renamed the default entry to (for example) `nixos-generation-default-15`.  This would be compared against other entries named (for example)`nixos-generation-20`. Since `'d'` is lexicographically greater than `'1'` (or any other digit), `nixos-generation-default-15` is ordered last, which is the one that systemd-boot chooses as the default selection.  This does seem a little hackish, but I think this is the best approach. I will add comments to the source explaining this.

This approach has the additional benefit that non-default system profiles would be respected.  If the user has run `nixos-rebuild boot --profile-name test`, and the latest `test` generation is not booting correctly, `systemd-boot` should only choose other `test` generations, not any other profile's generations.
