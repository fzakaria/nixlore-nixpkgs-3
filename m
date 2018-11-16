From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS services: When to have a package option
Date: Fri, 16 Nov 2018 21:08:27 +0000
Message-ID: <50476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50476
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
It has become somewhat of a pattern to add a `package` option to NixOS service modules for selecting a package to use for the service. Doing a quick count, of the ~600 service modules in nixpkgs about 120 of them have a `package` option. For comparison, the total amount of options in nixpkgs is about 7000. Every new NixOS option increases evaluation time for all NixOS system evaluations, whether you use it or not. Adding an option just because other services do it doesn't sound sensible. I'd rather add this option only once a need for it arises.

This is an issue to track opinions about this.

### Alternative
In general, all packages can already be overridden via overlays. To override the package `foo` with `foo2`:
```nix
{
  nixpkgs.overlays = [(self: super: {
    foo = self.foo2;
  })];
}
```

### The need for such an option

The 3 uses I see for a package option are:

- There are alternate packages you would want to use and being able to use different packages is an integral part of the module. Having an option makes this possibility discoverable. `postgresql` is such an example (`postgresql_9_3`, ..., `postgresql_11`).
- Using an overlay for it would require a lot of rebuilds, because overlays not only change the package the service uses, but all the other parts of the system as well. curl would be such an example.
- Using an overlay for it would change some other part of the system you don't want to change. E.g. 2 services that need the same package but different versions of it. An overlay couldn't change just one of them.

### Related

For reference, I used this to find these:
```bash
while true; do firefox $(git blame $(fzf) | rg '([^ ]+) .*package = mkOption' -or 'https://github.com/NixOS/nixpkgs/commit/$1'); done
```

#### Related discussions

- @domenkozar @Phreedom and @offlinehacker discussing such an option: https://github.com/NixOS/nixpkgs/pull/1099#issuecomment-26735837
- @joachifm being agains this option and @yegortimoshenko being for it: https://github.com/NixOS/nixpkgs/pull/48289#issuecomment-432277496
- @Infinisil being against this option and @Ekleog being for it: https://github.com/NixOS/nixpkgs/pull/49228#discussion_r228766338
- @Infinisil being against this option: https://github.com/NixOS/nixpkgs/pull/48036#discussion_r228851466
- @fmthoma being against this option and @ericsagnes being for it: https://github.com/NixOS/nixpkgs/pull/20385#issuecomment-260564134
- @Profpatsch questioning @nckx adding the option: https://github.com/NixOS/nixpkgs/commit/24048fa226f3#r13375587
- @joachifm questioning @rnhmjoj adding the option: https://github.com/NixOS/nixpkgs/pull/15228#discussion_r62103727 followup.. https://github.com/NixOS/nixpkgs/pull/18398
- @joachifm questioning @makefu adding the option: https://github.com/NixOS/nixpkgs/pull/19176#discussion_r81480381

#### Justified addings of the option
- Because there are multiple asterisk versions now: https://github.com/NixOS/nixpkgs/pull/22358
- Because there are multiple btsync versions now: https://github.com/NixOS/nixpkgs/pull/7215
- Because there are multiple datadog versions now: https://github.com/NixOS/nixpkgs/pull/40399
- Because there are multiple foundationdb versions: https://github.com/NixOS/nixpkgs/commit/5a24d99fa628
- Because there are multiple gitlab-runner versions now: https://github.com/NixOS/nixpkgs/pull/24254
- Because there are multiple apacheHttpd versions: https://github.com/NixOS/nixpkgs/commit/52c97adaba852a612d801332ce84c503680ff497
- Because there are multiple quassel versions: https://github.com/NixOS/nixpkgs/pull/20159
- Because there are multiple radicale versions now: https://github.com/NixOS/nixpkgs/pull/27826
- Because there are multiple riak versions now: https://github.com/NixOS/nixpkgs/pull/7827
- Because there are multiple samba versions: https://github.com/NixOS/nixpkgs/commit/8ec82fcb18cb
- Because there are alternate sick... versions: https://github.com/NixOS/nixpkgs/pull/46607
- Because there are multiple softether versions now: https://github.com/NixOS/nixpkgs/pull/29781
- Because there are multiple syncthing versions now: https://github.com/NixOS/nixpkgs/pull/11329
- Because there are multiple upower versions now: https://github.com/NixOS/nixpkgs/commit/df95a8cc2f92
- Because there are multiple varnish versions now: https://github.com/NixOS/nixpkgs/pull/37412
- Because there are multiple bspwd versions: https://github.com/NixOS/nixpkgs/pull/20384

#### Commits/PRs that add the option without justification
Mostly these are probably just people not knowing they can use overlays to do it. I'm pinging all of you in the hopes that you see that overlays could have been used instead or to potentially find other reasons to introduce such an option.

- @shlevy https://github.com/NixOS/nixpkgs/commit/5ee75e236c0c
- @zimbatm https://github.com/NixOS/nixpkgs/pull/30614
- @sheenobu https://github.com/NixOS/nixpkgs/pull/21877
- @fpletz https://github.com/NixOS/nixpkgs/commit/ed979124cad7
- @edef1c https://github.com/NixOS/nixpkgs/pull/12223
- @mbbx6spp https://github.com/NixOS/nixpkgs/pull/9880
- @pacien https://github.com/NixOS/nixpkgs/pull/46741
- @copumpkin https://github.com/NixOS/nixpkgs/commit/ced27b2966ec
- @nckx https://github.com/NixOS/nixpkgs/commit/fa3d7ea77ba1
- @etu https://github.com/NixOS/nixpkgs/pull/40565
- @pstn https://github.com/NixOS/nixpkgs/pull/39681
- @offlinehacker https://github.com/NixOS/nixpkgs/commit/1cdb6cfb0095
- @earldouglas https://github.com/NixOS/nixpkgs/commit/aae32e15af60
- @offlinehacker https://github.com/NixOS/nixpkgs/commit/988ed87e70e8
- @aespinosa https://github.com/NixOS/nixpkgs/pull/41909
- @Ekleog https://github.com/NixOS/nixpkgs/pull/42153
- @thoughtpolice https://github.com/NixOS/nixpkgs/commit/59acfd4f16ea
- @dotlambda https://github.com/NixOS/nixpkgs/pull/34974
- @offlinehacker https://github.com/NixOS/nixpkgs/commit/4947bacd52c7
- @Profpatsch https://github.com/NixOS/nixpkgs/pull/22636
- @lsix https://github.com/NixOS/nixpkgs/pull/11870
- @rickynils https://github.com/NixOS/nixpkgs/commit/8fc777ffd6bb
- @bjornfor https://github.com/NixOS/nixpkgs/commit/a44de69d06e3
- @LnL7 https://github.com/NixOS/nixpkgs/pull/44848
- @lethalman https://github.com/NixOS/nixpkgs/commit/614162ee6c4e
- @dezgeg https://github.com/NixOS/nixpkgs/commit/69b4f427b67f
- @roblabla https://github.com/NixOS/nixpkgs/pull/18152
- @markus1189 https://github.com/NixOS/nixpkgs/pull/34655

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50476
