From: "surr" <surr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to (cross-)compile wxMSW
Date: Wed, 12 Jun 2013 12:21:42 +0000
Message-ID: <612.c19321954@nixpkgs.nixlore.dev>
In-Reply-To: <612@nixpkgs.nixlore.dev>
References: <612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/612#issuecomment-19321954
X-GitHub-Login: surr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found an answer so issue may be closed.
```
      # XXX: We have troubles cross-compiling libstdc++ on MinGW (see
      # <http://hydra.nixos.org/build/4268232>), so don't even try.
      langCC = (crossSystem == null
                || crossSystem.config != "i686-pc-mingw32");
```
I never dealt with building mingw environment from source.
I have a wx application and want to move its compilation from debian to nix to avoid maintainance a bunch of crosscompiled libs.
