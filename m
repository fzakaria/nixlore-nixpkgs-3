From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replay Qt 5.12.3 version bump
Date: Sun, 01 Sep 2019 08:33:23 +0000
Message-ID: <66266.c526899163@nixpkgs.nixlore.dev>
In-Reply-To: <66266@nixpkgs.nixlore.dev>
References: <66266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66266#issuecomment-526899163
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I didn't realize that we have
```nix
{
 libsForQt5 = if stdenv.isDarwin then libsForQt511 else libsForQt512;
}
```
so the breakage of 5.12 on darwin doesn't seem too significant, though `qt5 = qt512;` isn't consistent with that, so that confused me a bit.  @matthewbauer: the inconsistency was introduced in #63707 &ndash; was that even intentional?
