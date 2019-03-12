From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-rebuild --switch` too slow, tracking issue
Date: Tue, 12 Mar 2019 02:21:27 +0000
Message-ID: <57477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57477
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm opening this issue to track some things I've done relating to the continuous slowdown of nixos evaluation performance over time.

My system takes 13 seconds to evaluate (`nix-instantiate '<nixpkgs/nixos>' -A system`), which is too long!

## What I've done
### Measurements
commit (release): instantiation time for demo.nix (`time nix-instantiate `[test.nix](https://gist.github.com/d7a0b176d11d824959c33a324c651e78)` -A system`, number of options (`cat $(nix-build --no-out-link nixos/release.nix -A options)/share/doc/nixos/options.json | jq 'keys[]' -r | wc -l`), number of modules (`nix-instantiate --eval -E 'builtins.length (import nixos/modules/module-list.nix)'`)

a6caed56607d42b9168c3f1054e7d5913060076f (19.03): 2.74, 7630, 887
37694c8cc0e9ecab60d06f1d9a2fd0073bcc5fa3 (18.09): 2.40, 6937, 831
c8c521f0c03189fd604247e2b2bbe4ab7081968f (18.03): 2.25, 6280, 772
3ba3d8d8cbec36605095d3a30ff6b82902af289c (17.09): 1.62, 5741, 737
2c1838ab99b086dccad930e8dcc504b867149a0c (17.03): 1.22, 5114, 669
52ef8b0d0d66055e799325f0b65d4ecb30f44e49 (16.09): 0.73, 4234, 590
dda40aa8d18c836cecf64742ace96e14662afdc6 (16.03): 0.65, 3624, 535
cc7c26173149348ba43f0799fac3f3823a2d21fc (15.09): 0.62, 3131, 493
770822493e3962d795739fafd522e771bfe06e3d (14.12): 0.60, 2451, 407

module count has increased by 118%
option count has increased by 211%
average option count per module has increased from 6.0 to 8.6
time has increased by 356%

### Turning off the options manual generation
I was hoping that the reason for the regression is due to all options being evaluated strictly, so here's [my branch](https://github.com/Infinisil/nixpkgs/commit/2050fcdd152af5fce2c93cc2a0de3eaa3be55d71) (probably could've just turned off the manual but oh well). Results: Decreases evaluation time by a constant of ~1 second, so my system now only takes 12 seconds.. Not good enough. See branch for a bit more info.

### Alternatively, earlier, offloading option generation to build time

Branch [here](https://github.com/Infinisil/nixpkgs/commit/7f82ce2f88ae7c1e4a5ea09e0d6d45cb6c229112). Results: Mostly failed, recursive Nix doesn't work very well and it brings a lot of limitations with it. See branch for a bit more info.

## Theory / Conclusion

Being out of time for now, I feel like the problem is a combination of:
- The `enable` options (and similar ones). These `enable` options are defined for every module and they need to be evaluated regardless of whether you use the module or not, so this adds up with the ~1110 `enable` options we have in 19.03, and ever increasing
- The module files itself. This ever increasing [list of modules](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/module-list.nix) to include by default means that Nix needs to parse and evaluate all of them, which of course takes an increasing amount of time.

So this would also mean that the number of options a module defines has only very little influence on evaluation time (in contrast to what I've thought and told other people for some time now)! Of course the manual penalty of 1s is still there, but that's almost negligible.

## Future Work

- Do some proper profiling with NIX_COUNT_CALLS=1 and/or NIX_SHOW_STATS=1
- Set up an automated way to track evaluation time for NixOS evaluation (maybe that already exists?)
- Now that we have the better cross compilation, how much worse is the performance due to that?

# Related

- The gist by @edolstra for a potential future Nix version with support for modules that would be fast by design: https://gist.github.com/edolstra/29ce9d8ea399b703a7023073b0dbc00d
- Somewhat related, a previous grave performance regression: https://github.com/NixOS/nixpkgs/issues/8152

# Pings

@edolstra @nbp @Profpatsch @rycee @aanderse @Ekleog @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57477
