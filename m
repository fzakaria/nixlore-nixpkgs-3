From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] Add gotty
Date: Mon, 21 Sep 2015 09:00:22 +0000
Message-ID: <9923.c141916483@nixpkgs.nixlore.dev>
In-Reply-To: <9923@nixpkgs.nixlore.dev>
References: <9923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9923#issuecomment-141916483
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seemed that my initial suggestion to use `cp` wasn't very good, I just assumed that the go subdirectory was in a temporary build dir when in fact it was already in the store. This has something to do with the go builder which probably populates some sort of environment for building, I still haven't read up. In any case, none of that really matters since gotty was already in a safe store path, i.e. just linking it in bin presents the executable to the profile.

And thanks!
