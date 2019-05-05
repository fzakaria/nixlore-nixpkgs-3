From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] memtest86-efi: init at 8.0
Date: Sun, 05 May 2019 11:13:14 +0000
Message-ID: <60967.c489416286@nixpkgs.nixlore.dev>
In-Reply-To: <60967@nixpkgs.nixlore.dev>
References: <60967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60967#issuecomment-489416286
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c0bw3b 

> Since this new variant is unfree users will need additional steps to use it. That's why I don't think it should take over the current memtest86 attribute name.

Normally I would agree with you, but in this specific case `memtest86` has been broken since at least 16.09, so it is unlikely there is anyone still using it.  It is unlikely anyone will be surprised when it starts to require `allowUnfree`.

Also, I don't think it makes sense to have three derivations `memtest86`, `memtest86plus` and `memtest86-efi` when there are really only two pieces of software: MemTest86 and MemTest86+.  I also don't think that `memtest86` should be an alias for `memtest86plus`, since it is slightly confusing based on the actual names for the packages.

That being said, I don't actually care about the name of the derivation that much, so if you're saying that you'll only merge in this PR if it is changed to be `memtest86-efi`, then I'll gladly make that change!
