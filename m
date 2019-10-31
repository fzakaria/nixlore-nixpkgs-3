From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3packages.stytra: init at 0.8.26
Date: Thu, 31 Oct 2019 21:03:45 +0000
Message-ID: <72353.c548567803@nixpkgs.nixlore.dev>
In-Reply-To: <72353@nixpkgs.nixlore.dev>
References: <72353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72353#issuecomment-548567803
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is blocked until https://github.com/NixOS/nixpkgs/pull/72378 is merged, but reviews in the meantime are welcome!

Edit: forgot to mention that the package is running according to my tests locally: 
```
> nix-shell -I nixpkgs=. -p 'python3.buildEnv.override { extraLibs = [ python3Packages.stytra ]; ignoreCollisions = true; }'
$ python -m stytra.examples.looming_exp
[success!]
```
