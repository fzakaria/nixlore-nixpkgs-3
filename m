From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: allow static build
Date: Thu, 19 Dec 2019 13:13:21 +0000
Message-ID: <75901.c567484145@nixpkgs.nixlore.dev>
In-Reply-To: <75901@nixpkgs.nixlore.dev>
References: <75901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75901#issuecomment-567484145
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@malbarbo That looks much better, a lot less mass-rebuilds.

There are still a few things rebuilding though ([these](https://gist.github.com/GrahamcOfBorg/6253122cbfcc0d0fe026f8ba42facaf7)), I don't understand why.

For example `lua52Packages.luaossl`:

```
% nix-diff /nix/store/aniavlxa7r8jcpxh3qszyf56f86bg802-lua5.2-luaossl-20190731-0.drv /nix/store/ayvgjygjanin06923zmri8lln3sqldhg-lua5.2-luaossl-20190731-0.drv
- /nix/store/aniavlxa7r8jcpxh3qszyf56f86bg802-lua5.2-luaossl-20190731-0.drv:{out}
+ /nix/store/ayvgjygjanin06923zmri8lln3sqldhg-lua5.2-luaossl-20190731-0.drv:{out}
• The input named `hook` differs
  - /nix/store/805aiik3hmq5zng7a95i6kyywrd97rzg-hook.drv:{out}
  + /nix/store/7skgffkl3gf74wk2x47smalsj2j73bkg-hook.drv:{out}
  • The input named `lua-5.2.4` differs
    - /nix/store/4a6h2k3mnq47q0wywmk86q31dg8fg3ka-lua-5.2.4.drv:{out}
    + /nix/store/lq3llx5009aslvj91bxqxzasw3nkqkdz-lua-5.2.4.drv:{out}
    • The set of input names do not match:
        - lua-arch.patch
    • The environments do not match:
        patches=/nix/store/jpkm2nm2m9xf9m9v44cr5lw9kx3b2rf7-lua-arch.patch
• The input named `lua-5.2.4` differs
  • These two derivations have already been compared
• The input named `luarocks-3.2.1` differs
  - /nix/store/i6l5aic8kjijwkmdy10car1p5rb7snr3-luarocks-3.2.1.drv:{out}
  + /nix/store/p7gjmpyld13yj1z2x6qp9swqmhqjsf45-luarocks-3.2.1.drv:{out}
  • The input named `lua-5.2.4` differs
    • These two derivations have already been compared
```

The difference is the absence of `lua-arch.patch`, but I don't see how this could be unless in some place `enableShared = false` was set for the normal `lua52Packages.luaossl`, which doesn't seem to be the case.

What am I missing?
