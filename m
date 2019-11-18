From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: Fix consistency check
Date: Mon, 18 Nov 2019 14:36:02 +0000
Message-ID: <73577.c555041578@nixpkgs.nixlore.dev>
In-Reply-To: <73577@nixpkgs.nixlore.dev>
References: <73577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73577#issuecomment-555041578
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it's due to the fixupPhase:
```
patching script interpreter paths in /nix/store/3rswdg5487qvg8v1g757bf01lprqkx4y-matomo-3.11.0
/nix/store/3rswdg5487qvg8v1g757bf01lprqkx4y-matomo-3.11.0/share/misc/cron/archive.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/506nnycf7nk22x7n07mjjjl2g8nifpda-bash-4.4-p23/bin/sh -e"
/nix/store/3rswdg5487qvg8v1g757bf01lprqkx4y-matomo-3.11.0/share/misc/composer/clean-xhprof.sh: interpreter directive changed from "/bin/bash" to "/nix/store/506nnycf7nk22x7n07mjjjl2g8nifpda-bash-4.4-p23/bin/bash"
/nix/store/3rswdg5487qvg8v1g757bf01lprqkx4y-matomo-3.11.0/share/misc/composer/build-xhprof.sh: interpreter directive changed from "/bin/bash" to "/nix/store/506nnycf7nk22x7n07mjjjl2g8nifpda-bash-4.4-p23/bin/bash"
/nix/store/3rswdg5487qvg8v1g757bf01lprqkx4y-matomo-3.11.0/share/vendor/szymach/c-pchart/coverage.sh: interpreter directive changed from "/bin/bash" to "/nix/store/506nnycf7nk22x7n07mjjjl2g8nifpda-bash-4.4-p23/bin/bash"
/nix/store/3rswdg5487qvg8v1g757bf01lprqkx4y-matomo-3.11.0/share/vendor/pear/archive_tar/sync-php4: interpreter directive changed from "/bin/sh" to "/nix/store/506nnycf7nk22x7n07mjjjl2g8nifpda-bash-4.4-p23/bin/sh"
/nix/store/3rswdg5487qvg8v1g757bf01lprqkx4y-matomo-3.11.0/share/vendor/leafo/lessphp/package.sh: interpreter directive changed from "/bin/sh" to "/nix/store/506nnycf7nk22x7n07mjjjl2g8nifpda-bash-4.4-p23/bin/sh"
```
