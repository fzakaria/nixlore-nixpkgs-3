From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mosh fails to connect with fish
Date: Sun, 14 May 2017 22:26:59 +0000
Message-ID: <25789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25789
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It looks like PR https://github.com/NixOS/nixpkgs/pull/24314 messed something up with fish environment as now connecting to a server with mosh fails giving

    fish: Unknown command 'mosh-server new -c 256 -s -l LANG=en_US.UTF-8 -l LC_ALL=en_US.UTF-8'
    fish: mosh-server 'new' '-c' '256' '-s' '-l' 'LANG=en_US.UTF-8' '-l' 'LC_ALL=en_US.UTF-8'

I reverted the commit (it was mistakenly merged into 17.03) and mosh started working again.

### Steps to reproduce

1. set `programs.mosh.enable = true;`
2. rebuild the system
3. `$ mosh localhost`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25789
