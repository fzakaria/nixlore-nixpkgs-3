From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: http-parser doesn't build with sandbox enabled
Date: Mon, 28 Sep 2015 02:03:19 +0000
Message-ID: <10091.c143621014@nixpkgs.nixlore.dev>
In-Reply-To: <10091@nixpkgs.nixlore.dev>
References: <10091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10091#issuecomment-143621014
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pure-darwin uses the OSX sandbox mechanism to restrict access to impure paths in the filesystem (among other things). It has a whitelist since there's some amount of impurity we'll always have to live with (eg libSystem).

I suspect `/usr/sbin/sysctl` is not on the whitelist by default, which would explain why the build is failing. IIRC the way to add paths to the whitelist is to use `__extraImpureHostDeps` attribute, e.g.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/pure-darwin/default.nix#L265

Can you try adding `__extraImpureHostDeps = [ "/usr/sbin/sysctl" ]` to the http-parser expression?

/cc @pikajude @copumpkin
