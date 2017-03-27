From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch --rollback scrambled ownership of home directories
Date: Mon, 27 Mar 2017 20:24:55 +0000
Message-ID: <24010.c289574783@nixpkgs.nixlore.dev>
In-Reply-To: <24010@nixpkgs.nixlore.dev>
References: <24010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24010#issuecomment-289574783
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still, that implies there is a "mutation leak" in user permissions. Files created for some user will always be potentially mishandled across rebuilds if users are added/removed or uid changes.

The only solutions I can think of are:

  * Never let a uid be created on a rebuild if it was created previously at any point in history. (New users must be given a uid that is unique over time)
  * Whenever a user is removed or its uid changes, search the file system for all files/dirs owned by that user and reassign ownership (either to a new uid or possibly to "root" when the user gets deleted). This option wouldn't actually *fix* the problem I had above because all of the folders would have been assigned to root and not reassigned when I ran the rollback.
