From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.stack seems to have incorrect runtime dependencies
Date: Wed, 04 May 2016 14:28:18 +0000
Message-ID: <15216.c216882333@nixpkgs.nixlore.dev>
In-Reply-To: <15216@nixpkgs.nixlore.dev>
References: <15216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15216#issuecomment-216882333
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stack is not just an executable -- it's also a library and that library is what is pulling in 1GB worth of dependencies. Just run
```
tree $(nix-build --no-out-link "<nixpkgs>" -A haskellPackages.stack)
```
and you'll see that the store path for stack contains lots and lots of other stuff in addition to the executable itself.
