From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-file-transfer: init at 3.4
Date: Fri, 27 Jul 2018 17:48:45 +0000
Message-ID: <44017.c408491579@nixpkgs.nixlore.dev>
In-Reply-To: <44017@nixpkgs.nixlore.dev>
References: <44017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44017#issuecomment-408491579
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting it to build with Qt was straightforward.

I still think its a good idea to have a knob there for people to easily turn the Qt part off. Qt is a huge dependency.
nix path-info -S gives me 56637032 for the non-Qt version and 391204728 for the Qt version.
If I read that correctly, that's ~57MB vs ~391MB.

I implemented a version in a seperate branch, which makes Qt optional:
https://github.com/xaverdh/nixpkgs/blob/aft-qt-optional/pkgs/tools/filesystems/android-file-transfer/default.nix
From there, we could either add both versions to all-packages.nix. Or we could just add the version with Qt turned on, and leave the knob there for people to override it?

Still if you think it's too much trouble, I can just add the Qt bits to this pull request.

By the way, with or without Qt, this *might* build on darwin (at least according to upstream).
But I don't have a darwin box, and am totally unfamiliar with packaging for darwin, so I marked it as linux only atm.
