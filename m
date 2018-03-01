From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stack on 17.09 #c882c4d fails on `stack new` complaining about AesonException
Date: Thu, 01 Mar 2018 20:41:41 +0000
Message-ID: <35260.c369723955@nixpkgs.nixlore.dev>
In-Reply-To: <35260@nixpkgs.nixlore.dev>
References: <35260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35260#issuecomment-369723955
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating `stack` is no trivial matter, unfortunately, because it has a rather large and complex dependency tree. There's a decent chance that we'd have to update other packages, too, to accommodate the new `stack` version. But then we run the risk of breaking other build that share the same dependencies but which cannot cope with the new versions. This gets messy quick.

I'll give it a shot and try whether an update is easy. If it's not, however, then I'd rather spend my time working on the `release-18.03` release which is going to come out in ~4 weeks anyway.
