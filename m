From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmonad: Allow alternative path
Date: Tue, 08 Nov 2016 18:24:10 +0000
Message-ID: <20260.c259217378@nixpkgs.nixlore.dev>
In-Reply-To: <20260@nixpkgs.nixlore.dev>
References: <20260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20260#issuecomment-259217378
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not propose this patch [upstream](https://github.com/xmonad/xmonad) instead? I'm not sure that nixpkgs is the right place for this, unless the patch either fixes a serious bug or is nix*-related.

That said, I'd instead refactor it as a one `do`-notated expression:
```
io $ do
  e <- user >>= doesDirectoryExist
  if e
    then getAppUserDataDirectory "xmonad"
    else return "/etc/xmonad"
```
, but that's of my personal preference and I haven't even seen xmonad's code style.
