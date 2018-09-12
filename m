From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scs: Fix darwin build
Date: Wed, 12 Sep 2018 17:24:22 +0000
Message-ID: <46551.c420730243@nixpkgs.nixlore.dev>
In-Reply-To: <46551@nixpkgs.nixlore.dev>
References: <46551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46551#issuecomment-420730243
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I described it in short here https://nixos.org/nixpkgs/manual/#sec-darwin. Basically, the `LC_ID_DYLIB` entry should point to the full path of the library otherwise linking against it won't work. Currently it's just the basename.

```
$ otool -D /nix/store/rg07dxydf8yb2kp0c1829cc3zvvp0dy4-scs-2.0.2/lib/libscsdir.dylib
/nix/store/rg07dxydf8yb2kp0c1829cc3zvvp0dy4-scs-2.0.2/lib/libscsdir.dylib:
libscsdir.dylib
```
