From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to cross compile pkgs.gcc
Date: Fri, 11 May 2018 00:08:49 +0000
Message-ID: <25212.c388221922@nixpkgs.nixlore.dev>
In-Reply-To: <25212@nixpkgs.nixlore.dev>
References: <25212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25212#issuecomment-388221922
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, thanks for the explanation. This is a lot clearer now.

For what it's worth, this tweak to cc-wrapper allowed me to cross compilation working.

```
  coreutils_bin = if (buildPlatform != hostPlatform)
                  then getBin buildPackages.coreutils
                  else (if nativeTools
                        then ""
                        else getBin coreutils
                       );
```

I'm sure some part of that is redundant, but it seems to work.
