From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't owerride wrapper
Date: Fri, 27 May 2016 09:07:09 +0000
Message-ID: <15743.c222097843@nixpkgs.nixlore.dev>
In-Reply-To: <15743@nixpkgs.nixlore.dev>
References: <15743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15743#issuecomment-222097843
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure (traceback would help, run `nixos-rebuild switch --show-trace`) but I think it's because `rxvt_unicode` which you pass into the wrapper doesn't have `.override`. It may be because of how `overrideDerivation` works.

It would be interesting to find out why does this happen, but meanwhile I think that we can relax this code to accept more packages.

What documentation would you like to see?
