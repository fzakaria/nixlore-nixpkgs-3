From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restrict nixpkgs
Date: Fri, 04 Mar 2016 14:03:51 +0000
Message-ID: <13625.c192294564@nixpkgs.nixlore.dev>
In-Reply-To: <13625@nixpkgs.nixlore.dev>
References: <13625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13625#issuecomment-192294564
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am with @vcunat on 1. and 3.
For 2. I propose to use 3. (an 'official' way to plug repos together) and make non-official but public repositories discoverable by machine. The paludis package manager from exherbo has a special repository-containing type of repository. This way a user can 'install'/'remove'/'manage'/'query' all sorts of repositories on her own. The paludis people go as far as they also collect package names and dependencies for foreign repositories, such that the user has a global view of possibly available software. This, e.g., allows for easy in-house software repositories (special versions, patches).

To emphasize my proposal, the most important part would be a clearly defined and clean interface that allows people to manage foreign repositories (especially packages from there) and let foreign packages interact with / depend on official ones in a consistent manner. By that, we would reduce the pressure on people to get their packages into the official repository in cases of doubt. And it would reduce the maintenance burden from the official package tree (e.g. for esoteric packages, which could easily be outsourced).
