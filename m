From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nobody/nogroup shouldn't be used
Date: Wed, 24 Jul 2019 06:40:37 +0000
Message-ID: <55370.c514501755@nixpkgs.nixlore.dev>
In-Reply-To: <55370@nixpkgs.nixlore.dev>
References: <55370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55370#issuecomment-514501755
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can nixos tests be excluded from this list? 

If we look at ```nixos/test/certmgr.nix```, those tests should definitely be changed as their use of nobody/nogroup is not correct. That being said, ```nixos/tests/buildbot.nix``` is a false positive.

> Also, the command-fu to regerate this list would be appreciated.

I have updated the original post with the grep invocation.
