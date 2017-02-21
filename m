From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: Refactor and introduce server module
Date: Tue, 21 Feb 2017 18:01:49 +0000
Message-ID: <17106.c281425661@nixpkgs.nixlore.dev>
In-Reply-To: <17106@nixpkgs.nixlore.dev>
References: <17106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17106#issuecomment-281425661
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I moved the copying stuff into the services' `preStart` section.

@joachifm As you were asking for a Changelog (wherever that would go to): There are (theoretically) user-visible changes for the openafs client users. This PR drops support for kerberos4, which is outdated for more than 15 years now and known to be insecure. It was never working together with a kerberos 5 installation in the first place, as the installed binaries collided. Dropping support for kerberos 4 also got rid of the collision. In the rare case that there are users of a openafs client on NixOS that use kerberos 4 for authentication, it would be time to change, now.
