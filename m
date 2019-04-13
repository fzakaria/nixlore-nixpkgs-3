From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-screenshot: init at 4.1.8
Date: Sat, 13 Apr 2019 09:07:00 +0000
Message-ID: <59242.c482791813@nixpkgs.nixlore.dev>
In-Reply-To: <59242@nixpkgs.nixlore.dev>
References: <59242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59242#issuecomment-482791813
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed another version that uses `fetchpatch` instead of adding the patch to nixpkgs, removed debug statements and hardcoded `xdg-open`. I don't really like we effectively patch twice now, but alas :-D

I looked into other places in nixpkgs on how it's done, it seems for GTK applications where `wrapGappsHook` is used, we just add it to the wrapper already present anyhow.

For QT application, we currently don't have a wrapper (but might get one soon: https://github.com/NixOS/nixpkgs/pull/54525), so I think hardcoding this for now is fine.

@worldofpeace good to merge?
