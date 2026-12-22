From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/swap: allow using fallocate for swapfiles
Date: Tue, 22 Dec 2026 14:11:28 +0000
Message-ID: <589996.rc5018430693@nixpkgs.nixlore.dev>
In-Reply-To: <589996.patch.7ca50a20618f@nixpkgs.nixlore.dev>
References: <589996@nixpkgs.nixlore.dev> <589996.patch.7ca50a20618f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589996#discussion_r5018430693
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222141128._i9_0wul8LDTW8lLNc0M9xN-0eIoPTUx53n3pLPW41s@z>

> diff --git a/nixos/tests/swap-file-fallocate.nix b/nixos/tests/swap-file-fallocate.nix

FWIW this test would pass even with `dd` because the test doesn't really prove that fallocate was used. From the top of my head I'd suggest something like:

```
machine.succeed("journalctl -b -u mkswap-var-swapfile.service | grep 'using fallocate'")
```
