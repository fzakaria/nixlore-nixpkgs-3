From: "JayVii" <JayVii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Corrupt fix-sweave-exit-code.patch at R
Date: Sun, 07 May 2017 19:18:14 +0000
Message-ID: <25572.c299728063@nixpkgs.nixlore.dev>
In-Reply-To: <25572@nixpkgs.nixlore.dev>
References: <25572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25572#issuecomment-299728063
X-GitHub-Login: JayVii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm. Have the same issue:
```
unpacking source archive /nix/store/ahvpik8cyjhgirc6zb14hhhc4l554lvh-R-3.3.3.tar.gz
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0source root is R-3.3.3
  setting SOURCE_DATE_EPOCH to timestamp 1488788159 of file R-3.3.3/src/library/utils/inst/doc/Sweave.pdf
  patching sources
  applying patch /nix/store/qnbw3qijmgcyldy30wf66bxyq5cwasbn-no-usr-local-search-paths.patch
  patching file configure
  Hunk #1 succeeded at 3731 (offset -69 lines).
  applying patch /nix/store/wyfr6an0xj2iiwa8fkrryyzrrv5wnvnk-fix-sweave-exit-code.patch
  patching file src/library/utils/R/Sweave.R
  Hunk #1 FAILED at 1.
  Hunk #2 FAILED at 452.
  Hunk #3 FAILED at 577.
  3 out of 3 hunks FAILED -- saving rejects to file src/library/utils/R/Sweave.R.rej
  builder for ‘/nix/store/y6n3klamjnqnw2mx6rlia5f7829amqnb-R-3.3.3.drv’ failed with exit code 1
  )
```

EDIT: R-3.4.0 from the unstable branch installs and works fine. so either commit [5e5d16f](https://github.com/NixOS/nixpkgs/commit/5e5d16f425397fd7cb1b42256a0dc25e76e1b4bc) or [d16c38a](https://github.com/NixOS/nixpkgs/commit/d16c38a260ef41ae648f994918f491437fb7c75c) fixed it.
