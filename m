From: "butterflya" <butterflya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evolution:configure script refers to /usr/bin/file
Date: Sat, 11 Mar 2017 19:15:00 +0000
Message-ID: <23757.c285892819@nixpkgs.nixlore.dev>
In-Reply-To: <23757@nixpkgs.nixlore.dev>
References: <23757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23757#issuecomment-285892819
X-GitHub-Login: butterflya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor Do you mean in `stdenv.sh` and adding `file` as a build dependency on every package? (I can also fix it such that not specifying `file` as a dependency doesn't fix it automatically, but I'd prefer to just have it always work automatically.)

I think `https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/nix/default.nix` is currently unreadable; i.e. what is `prevStage`, etc. How is it all tied together? This first requires cleanup before I will add any new feature there. 

There are other packages which already do things in exactly the same way as this PR. I am not against fixing it in some other way, but that should be done as part of different PR. I.e., this should be merged, a new issue should be opened describing the exact semantics that are desired and then we can undo this work again and also remove the logic from the packages where it is already done in the same way as I did here.
