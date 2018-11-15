From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linux packages on stable channels
Date: Thu, 15 Nov 2018 16:50:11 +0000
Message-ID: <50412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50412
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @NeQuissimus

Hi, opening this issue to get in touch with you @NeQuissimus.

New kernel releases don't reach stable channels, and it's kind of an issue. When 18.03 was the current stable, if memory serves, `linuxPackages_latest` was at one point downgraded since the version that was tracked as latest was EOL'd and the newer versions weren't added. See #43235.

There's no EOL date for 4.18 yet, but the situation will probably arise soon that on nixos-18.09 `latest` would need to be downgraded to the LTS (4.14).

In my opinion, and I believe some others too[who?], it would be much better to keep `_latest` the latest release, and also backport all the new versions to the *current stable* branches. That is, without changing the default! Other than ensuring no downgrades, one advantage into adding new releases is that the stable channels keep being compatible with bleeding edge hardware more easily.

Is there anything causing issues with your (automated, I presume) updates with regards to adding new releases to the stable channels? Is there anything I can help with?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50412
