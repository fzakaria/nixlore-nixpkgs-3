From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updated mysql Package to support the change of root password of the mysql-server
Date: Wed, 07 Nov 2018 02:40:12 +0000
Message-ID: <48913.r172321403@nixpkgs.nixlore.dev>
In-Reply-To: <48913@nixpkgs.nixlore.dev>
References: <48913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48913#pullrequestreview-172321403
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi! :wave: 

First of all, thanks for contributing, not always easy to get a first contribution into an established project!

* * *

Though, I'm sorry, this PR cannot be merged as-it-is in `release-18.09`.

 1. This is not a backport of a change from `master`
 1. The change is possibly not doing the right thing

More explanation follows.

* * *

#### Not a backport

Most *changes* to the behaviour of NixOS modules will mirror changes made in the master branch. And few of those changes are actually backported, mostly for forward and backward compatibility's sake, or to fix bugs.

In this particular case, the change would need to be made on master first, then reviewed and merged on master before going into `release-18.09` (the current stable).

#### The change is possibly not doing the right thing

The configuration option used, `rootPassword` does not contain the root password:

> `rootPassword`: Path to a file containing the root password, modified on the first startup. Not specifying a root password will leave the root password empty.

This means that the current change will pass a *filename* as the `-p` parameter to the `mysql` command.
