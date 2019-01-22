From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC on macOS fails with undefined symbols related to iconv.
Date: Tue, 22 Jan 2019 22:50:14 +0000
Message-ID: <46814.c456593999@nixpkgs.nixlore.dev>
In-Reply-To: <46814@nixpkgs.nixlore.dev>
References: <46814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46814#issuecomment-456593999
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reminding me! I usually like to wait to make sure these things don't cause catastrophic issues. But this has been in master for a little bit so we can definitely cherry pick.

I put it in 88157a2a4898d5d6ed811dbedd9cb53dabd98c40 in staging-18.09. It should be merged into release-18.09 in a few weeks. For now, you should be able to get it directly from unstable:

```
$ nix-env -iA ghc -f channel:nixpkgs-unstable
```

(for ghc 863)
