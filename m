From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Per RFC45, remove all unquoted URLs
Date: Thu, 02 Apr 2020 03:39:13 +0000
Message-ID: <83909.c607603376@nixpkgs.nixlore.dev>
In-Reply-To: <83909@nixpkgs.nixlore.dev>
References: <83909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83909#issuecomment-607603376
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, if you manually resolve conflicts, how many conflicts do you need to resolve (normalised per 24h, say)? 

Thus far it's been a total of two.   One I resolved prior to pushing which crept in while I was actually performing the work.  The second was the one I resolved earlier today.  I had expected between 6-10/day, but it seems to be far fewer.  (EDIT: Make that three, one just now.)

> This fully parses the Nix files and does replacement based on the AST node, not on strings. As such I'm very confident that it should work very well without false negative or positives, and I'd be in favor of using it instead. Since recently it also supports verification, which can be used by ofborg to check that no unquoted urls are used.

That's wonderful.  It is, of course, the correct way to do it.  My way was just a hack way that I decided to spend a boring afternoon on.  If you do decide to run it and make a pull request, I would be interested in a diff between the two.

>  (ofborg reports rebuilds right now, although fortunately very few)

I'll look into that and fix them.

EDIT2: It seems that the packages ofborg is reporting to have rebuilt have the following:

1. [mendeley](https://github.com/NixOS/nixpkgs/blob/e131f0f1f68c9f93124e72106736cf34b806d612/pkgs/applications/office/mendeley/default.nix#L140) ([master](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/office/mendeley/default.nix#L140))
2. [iosevka](https://github.com/NixOS/nixpkgs/blob/e131f0f1f68c9f93124e72106736cf34b806d612/pkgs/data/fonts/iosevka/bin.nix#L19) ([master](https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/fonts/iosevka/bin.nix#L19))
3. [ipfs-migrator](https://github.com/NixOS/nixpkgs/blob/e131f0f1f68c9f93124e72106736cf34b806d612/pkgs/applications/networking/ipfs-migrator/default.nix#L22) ([master](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/ipfs-migrator/default.nix#L22)) (also the [deps](https://github.com/NixOS/nixpkgs/blob/e131f0f1f68c9f93124e72106736cf34b806d612/pkgs/applications/networking/ipfs-migrator/deps.nix#L6) file ([master](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/ipfs-migrator/deps.nix#L6)))
4. [documentation-highlighter](https://github.com/NixOS/nixpkgs/blob/e131f0f1f68c9f93124e72106736cf34b806d612/pkgs/misc/documentation-highlighter/default.nix#L5) ([master](https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/documentation-highlighter/default.nix#L5))
5. [lumo](https://github.com/NixOS/nixpkgs/blob/e131f0f1f68c9f93124e72106736cf34b806d612/pkgs/development/interpreters/clojurescript/lumo/default.nix#L282) ([master](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/clojurescript/lumo/default.nix#L282))

As well as some random nixos test.

I hand-checked these packages, and the blob for them are linked in the list.  None of them seem wrong.  And moreover, the only package these share as inputs are stdenv, and if I messed something with THAT up, then there would be more than these five.

So I'm not sure what is up with these rebuilds.

I'd link to the diff directly, but these files aren't in the default view of this diff.
