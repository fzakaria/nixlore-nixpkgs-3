From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Add primus
Date: Fri, 16 May 2014 07:46:30 +0000
Message-ID: <2669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2669
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds primus: https://github.com/amonakov/primus

For a 64bit + 32bit system the LD_LIBRARY_PATH must contain both the 32bit and 64bit primus libraries. Providing a different primusrun for each architecture does not work as expected. Using steam under wine, for instance, can involve both 32bit and 64bit process. All of which inherit the same LD_LIBRARY_PATH.

Perhaps this should only be done if a config is set?

Both bumblebee and virtualgl will need similar setups. Full support requires at least bumblebee to be changed. Even so, I'd like to get this pull request accepted before completing bumbleebee and virtualgl. That way I can incorporate any changes into those developments.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2669
base-commit: 3ce6ce149e8f9c27367c94c3c024ab04be89e7eb
