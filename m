From: "drewkett" <drewkett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scrapy: init at 1.0.5
Date: Thu, 21 Apr 2016 22:58:56 +0000
Message-ID: <14878.c213151524@nixpkgs.nixlore.dev>
In-Reply-To: <14878@nixpkgs.nixlore.dev>
References: <14878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14878#issuecomment-213151524
X-GitHub-Login: drewkett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I enabled `nix.useChroot` on my system, ran `nixos-rebuild switch`. And then ran `nix-build -A pythonPackages.scrapy` and it built just fine. The import error is from a missing module `pytest` which only comes up on testing the package, which must not have run when it was built. Does it run the tests when it builds the pacakge?
