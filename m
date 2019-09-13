From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] k2pdfopt: Fix for mupdf 1.16.1
Date: Fri, 13 Sep 2019 23:56:41 +0000
Message-ID: <68706.r288293483@nixpkgs.nixlore.dev>
In-Reply-To: <68706@nixpkgs.nixlore.dev>
References: <68706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68706#pullrequestreview-288293483
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this does cause a regression in the llpp package, please address

```
builder for '/nix/store/xfds7ih75x78gk3y3ggxd3ppjd7012sd-llpp-31.drv' failed with exit code 1; last 10 log lines:
  unpacking source archive /nix/store/108fgxx0k26n81pg1hz61z324nrsihaa-llpp
  source root is llpp
  patching sources
    @pytest.mark.parametrize('center_data', [True, False])
    @pytest.mark.parametrize('fit_mean', [True, False])
  applying patch /nix/store/as3s6xwhsx91misbwycv9pk6v95bfgav-fix-build-bash.patch
  patching file build.bash
  Hunk #2 FAILED at 38.
  Hunk #3 FAILED at 89.
  Hunk #4 succeeded at 226 (offset 3 lines).
  Hunk #5 succeeded at 280 (offset 3 lines).
  2 out of 5 hunks FAILED -- saving rejects to file build.bash.rej
cannot build derivation '/nix/store/ydhacmyxyw6dz42r791al55mdkxpfwa7-env.drv': 1 dependencies couldn't be built
[17 built (1 failed), 36 copied (381.8 MiB), 88.7 MiB DL]
error: build of '/nix/store/ydhacmyxyw6dz42r791al55mdkxpfwa7-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/68706
1 package failed to build:
llpp
```

looks like some of the patches are no longer needed or have changed
