From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scribus fails to build on unstable
Date: Sat, 21 Mar 2020 01:43:36 +0000
Message-ID: <83003.c601975415@nixpkgs.nixlore.dev>
In-Reply-To: <83003@nixpkgs.nixlore.dev>
References: <83003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83003#issuecomment-601975415
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl I think the issue description is slightly inaccurate/confusing: It says `nix-env -i scribus` but the build logs show `scribus-1.5.5`, which is `pkgs.scribusUnstable` (only that version has 1.5.5).

@turboMaCk I think your nixpkgs version is too old. Your metadata shows

```
- channels(marek): `"nixos-20.03pre212208.8130f3c1c2b"`
```

which is commit 8130f3c1c2b, which does not have the fix from #79585 (commit 89e9f68).

I think you simply need to update.

I cannot reproduce it on current branches: Both `pkgs.scribus` and `pkgs.scribusUnstable` download fine for me from the binary cache on the nixpkgs `master` and `nixos-unstable` branches.

Closing optimistically; please reopen if my guess is wrong.
