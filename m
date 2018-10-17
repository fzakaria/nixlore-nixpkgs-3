From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Monero for upcoming hard fork
Date: Wed, 17 Oct 2018 13:59:18 +0000
Message-ID: <48301.c430639607@nixpkgs.nixlore.dev>
In-Reply-To: <48301@nixpkgs.nixlore.dev>
References: <48301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48301#issuecomment-430639607
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh... tried to backport and it looks like something broke; this is on current master:

```
 $ exec env -i NIXPKGS_ALLOW_UNFREE=1 nix-build -A monero-gui --max-jobs 1
these derivations will be built:
  /nix/store/g0l9rxznmiaiy3dwva9ha7690nh4sp1j-source.drv
  /nix/store/bd6ay96gkrbjk8ph51mg75icicy68wvj-monero-gui-0.13.0.2.drv
building '/nix/store/g0l9rxznmiaiy3dwva9ha7690nh4sp1j-source.drv'...

trying https://github.com/monero-project/monero-gui/archive/v0.13.0.2.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   136    0   136    0     0    635      0 --:--:-- --:--:-- --:--:--   632
100 2846k    0 2846k    0     0  1562k      0 --:--:--  0:00:01 --:--:-- 3764k
unpacking source archive /build/v0.13.0.2.tar.gz
fixed-output derivation produced path '/nix/store/f59rc7qmr2b1f1jyychwln3p4nw7lm1w-source' with sha256 hash '17b1ihq52rincix44ldj2k6dfy0qyf5007j32bwly3r1ik511yhx' instead of the expected hash '02419rqi3zfy6yjyw3b3gvkbxh2ypdfpijiiklc7lyblb9nnjr68'
cannot build derivation '/nix/store/bd6ay96gkrbjk8ph51mg75icicy68wvj-monero-gui-0.13.0.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bd6ay96gkrbjk8ph51mg75icicy68wvj-monero-gui-0.13.0.2.drv' failed
Command exited with non-zero status 1

 → exit status: 1
```

Either: the hash wasn't right in this PR (but then what did ofborg build?) or upstream moved the tag (uuuuuuuuggghhhhhh). @rnhmjoj any ideas which of the two happened? Is the new hash expected? Did something happen to monero-gui (and would you know? are you following that project?)

(oh, and all negative feelings are towards the situation, not towards the people here.)
