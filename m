From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 not found when upgrading from 18.03 to 18.09
Date: Tue, 18 Sep 2018 10:25:38 +0000
Message-ID: <46818.c422339955@nixpkgs.nixlore.dev>
In-Reply-To: <46818@nixpkgs.nixlore.dev>
References: <46818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46818#issuecomment-422339955
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a warning (trace) not an error, but that's obviously not very clear (my bad), so installing and then running gnome should work fine. Introduced in this PR https://github.com/NixOS/nixpkgs/pull/43992 where we've moved away from making a custom session file in favor of using what upstream offers.

@jtojnar suggests a fix to eliminate the warning [here](https://github.com/NixOS/nixpkgs/pull/43992#commitcomment-30087235) which we should probably do (and backport to 18.09).
