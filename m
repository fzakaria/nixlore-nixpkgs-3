From: "lverns" <lverns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-desktopitem: make genericName optional
Date: Wed, 28 Feb 2018 13:12:25 +0000
Message-ID: <26416.c369234735@nixpkgs.nixlore.dev>
In-Reply-To: <26416@nixpkgs.nixlore.dev>
References: <26416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26416#issuecomment-369234735
X-GitHub-Login: lverns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg I don't know what the reason for that decision was originally, but I agree that putting it in the root would make more sense.

Unfortunately, that would be a breaking change.

Doing `grep makeDesktopItem -R pkgs -l - | wc -l` on master right now reveals that this function is used in 95 files. All of these occurrences would have to be updated to pull from the new location, but I don't think that sounds like too much work.

Would it make sense to change that in this PR since this PR will cause a rebuild anyway, or would it be better to have such a change in a different PR,  since it really is a different sort of change?
