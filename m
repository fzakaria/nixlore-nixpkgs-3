From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goPackages: make it easier to automate updates
Date: Thu, 10 Mar 2016 19:32:09 +0000
Message-ID: <13819.c195011250@nixpkgs.nixlore.dev>
In-Reply-To: <13819@nixpkgs.nixlore.dev>
References: <13819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13819#issuecomment-195011250
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From @edolstra on 7760d6e: 

---

> Yeah, sorry for being a bit abrupt about reverting this, but I've learned it's better to revert quickly when dealing with commits that have a potentially high impact. (E.g. last year wkennington introduced some new derivation style that IMHO wasn't a good idea, and when I finally decided to revert that, it took me half a day to untangle the web of commits that depended on those changes. In this case there were already two commits depending on this commit. Since `go-packages.nix` contains hundreds of packages, )
> 
> Note I'm not necessarily opposed to this commit, but it's kind of a "strategic" change that requires some careful thought, for these reasons:
> - It introduces the notion of writing packages in JSON format rather than as Nix expressions. I don't know if that's something we want to promote. In any case it's a new derivation style, and those should always be carefully considered since they make it harder for people to understand / modify a package.
> - It introduces yet another auto-update mechanism, and we already have a lot of those, most of them only used by the person who introduced them. (E.g. `gnupdate`, the `.upstream` files, language-specific mechanisms...) This too raises the burden for someone else to modify a package because they have to figure out how the particular auto-updater for that package works. We should really come up with a universal auto-update tool, or at least a standard for what they should do (e.g. update Nix expressions in place or overwrite an external version file?).
> - (Slightly tangential) It further entrenches `go-packages.nix`, which I already objected to when it was introduced. We don't have a giant `c-packages.nix` for everything written in C either. Having one big file is suboptimal e.g. due to the risk of conflicts between different PRs, inability to do `git log` to see the history of an individual package, etc.
> 
> The meta-problem is of course that we don't have a good process for dealing with such changes. Hopefully #13602 will help a bit with that.
