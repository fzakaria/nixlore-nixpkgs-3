From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WINE configuration?
Date: Fri, 10 Aug 2018 22:54:59 +0000
Message-ID: <10165.c412226757@nixpkgs.nixlore.dev>
In-Reply-To: <10165@nixpkgs.nixlore.dev>
References: <10165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10165#issuecomment-412226757
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was looking into implementing something like this, but I think it is infeasible in the general case. Most Linux software can separate its installation location from its configuration/data location, but this is not the case for most older Windows applications. They store configuration in their installation directory, and expect to be able to modify the registry at install and run time. Modern Windows software should store mutable data in AppData, but wine does not appear to provide a way to store this outside of the prefix, and you still have the problem of the registry.

The only way I could see of making declarative Wine prefixes work would be to use a filesystem overlay over the installation prefix in the Nix store to store mutable data. Windows actually does [something similar](https://blogs.msdn.microsoft.com/oldnewthing/20150902-00/?p=91681) to maintain compatibility with old software, but I think this is a lot of complexity for relatively little gain.
