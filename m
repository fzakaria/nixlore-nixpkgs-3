From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnURL is being build with the wrong configure switches
Date: Sun, 08 Oct 2017 14:19:04 +0000
Message-ID: <30219.c335009739@nixpkgs.nixlore.dev>
In-Reply-To: <30219@nixpkgs.nixlore.dev>
References: <30219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30219#issuecomment-335009739
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm the upstream maintainer (and part of the upstream project, GNUnet).
Let's say "it is complicated".
The short story is we don't want GNUnet to depend on the whole kitchen when we just require the knife, fork and an oven. gnURL started out as a minimal fork of cURL that you still need to build and configure somehow with the cURL build-system (similar to how every fork of every project must still be build with configure options, compare to Icecat and Firefox or Neomutt and Mutt).

After a bit of work in the last versions, since late 2016(?) when I took over maintainership of gnURL I arrived at a point where the original goals of it were fulfilled.
Now we don't want to rely on gnURL, but it goes deep down in cURL code to get us what we would want to get from cURL without gnURL.
You can search our bugtracker (https://gnunet.org/bugs/search.php?project_id=13&search=gnurl&sticky=on&sort=last_updated&dir=DESC&hide_status=90&match_type=0) for recent discussions on this (in particular https://gnunet.org/bugs/view.php?id=5084 and its child ticket https://gnunet.org/bugs/view.php?id=5131).
The underlying cURL issues are on cURLs TODO list, but it is no task that can be done quickly.

We are investigating libwget2 to get rid of gnURL, but the need for gnURL will stick around for quiet some time until (if at all) something smaller is found.

It made its way into Nix as a dependency of GNUnet.
