From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] users-groups: add skel support via environment.etc.skel
Date: Tue, 24 Mar 2020 17:53:26 +0000
Message-ID: <78648.c603407465@nixpkgs.nixlore.dev>
In-Reply-To: <78648@nixpkgs.nixlore.dev>
References: <78648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78648#issuecomment-603407465
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do we need `/etc/skel`? We could also just specify a directory in the Nix store to use as a skeleton. The use of `/etc` should generally be avoided for configuration files/data that are internal to one program (in this case, `update-users-groups.pl`). Also, using a global directory like `/etc/skel` precludes having different skeletons for different users, which could be avoided if we had an option like `users.users.*.skeleton = ... derivation that creates some files ...`.
