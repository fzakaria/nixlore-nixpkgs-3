From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext: Add macOS warning patch
Date: Fri, 31 Jan 2020 05:28:36 +0000
Message-ID: <78820.r351299344@nixpkgs.nixlore.dev>
In-Reply-To: <78820@nixpkgs.nixlore.dev>
References: <78820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78820#pullrequestreview-351299344
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works as intended:
```
[nix-shell:~/.cache/nix-review/pr-78820-1/nixpkgs]$ git checkout refs/nix-review/0
Previous HEAD position was d9e4fc31ea7 gettext: Add macOS warning patch
HEAD is now at 16ffc74a323 Merge pull request #71557 from r-ryantm/auto-update/enchant

[nix-shell:~/.cache/nix-review/pr-78820-1/nixpkgs]$ LC_ALL=en_RU.UTF-8 nix-shell -Q -I nixpkgs=`pwd` -p wget --run wget
bash: warning: setlocale: LC_ALL: cannot change locale (en_RU.UTF-8): No such file or directory
Warning: Failed to set locale category LC_NUMERIC to en_RU.UTF-8.
Warning: Failed to set locale category LC_TIME to en_RU.UTF-8.
Warning: Failed to set locale category LC_COLLATE to en_RU.UTF-8.
Warning: Failed to set locale category LC_MONETARY to en_RU.UTF-8.
Warning: Failed to set locale category LC_MESSAGES to en_RU.UTF-8.
wget: missing URL
Usage: wget [OPTION]... [URL]...

Try `wget --help' for more options.

[nix-shell:~/.cache/nix-review/pr-78820-1/nixpkgs]$ git checkout refs/nix-review/1
Previous HEAD position was 16ffc74a323 Merge pull request #71557 from r-ryantm/auto-update/enchant
HEAD is now at d9e4fc31ea7 gettext: Add macOS warning patch

[nix-shell:~/.cache/nix-review/pr-78820-1/nixpkgs]$ LC_ALL=en_RU.UTF-8 nix-shell -Q -I nixpkgs=`pwd` -p wget --run wget
bash: warning: setlocale: LC_ALL: cannot change locale (en_RU.UTF-8): No such file or directory
wget: missing URL
Usage: wget [OPTION]... [URL]...

Try `wget --help' for more options.
```

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
