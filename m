From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Drop Qt 5.5 and Qt 5.7 from master
Date: Sat, 25 Mar 2017 10:06:08 +0000
Message-ID: <24299.c289202130@nixpkgs.nixlore.dev>
In-Reply-To: <24299@nixpkgs.nixlore.dev>
References: <24299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24299#issuecomment-289202130
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin In 17.03 5.7 is the default Qt so we can't drop it at least. Maybe we can kill 5.5. though.

Very much yes for this, after it gets merged I want to make another attempt at unification of Qt builders (the lesser there are distinct versions the better). Currently I make a patch for current Qt and run `git diff HEAD~1 HEAD | sed 's,current_version,some_version,g | patch -p1` which is error-prone when I amend later (see for example https://github.com/NixOS/nixpkgs/commit/dd385d94684e7c09afd6ab3bd9ca19dd95bb5404).

EDIT: The default was changed to 5.6, so this can be applied to release too. Yay!
