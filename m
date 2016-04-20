From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get representatives for NixOS assigned to the OSS-Security "distros" mailing list
Date: Wed, 20 Apr 2016 18:36:38 +0000
Message-ID: <14819.c212550422@nixpkgs.nixlore.dev>
In-Reply-To: <14819@nixpkgs.nixlore.dev>
References: <14819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14819#issuecomment-212550422
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The purpose of that mailing list is to coordinate important security updates behind-the-scenes, i.e. serious vulnerabilities are disclosed to the members of that list before the general public learns about them. This gives distributors a head start of, say, 2 weeks until the publication of the CVE so that they have a chance to prepare package updates ahead of time and to release them to their users at the same time as the CVE is published, thereby minimizing the window of exposure of their users.

Since the members of that list have access to extremely sensitive material, representatives we suggest should be reliable, long-term contributors of the project who are well connected within the NixOS community.

Furthermore, these representatives must have the ability to prepare package updates _secretly_. For example, suppose a serious vulnerability is discovered in `glibc`. Then the best possible solution would be for our representative to patch `glibc`, re-build most of the Nixpkgs package set for Linux/i686 and Linux/x86_64, and to upload all those builds to `cache.nixos.org`. At the time of the coordinated release date -- when the vulnerability becomes public --, the appropriate patch to the `glibc` Nix expression is then checked into our Git repository so that everyone can see it. The important bit it is that at the time that patch hits the Nixpkgs repository all the binary packages for the new state are already available for download.

Obviously, that procedure can be re-fined a lot, still, but the point I am trying to make is that our representatives need the ability to mess with `hydra.nixos.org` and `cache.nixos.org` in a way that's invisible to the rest of the world, i.e. without going through the public Git repository.

This means, IMHO, that our representative pretty much have to be @edolstra and @rbvermaa, because no-one else has the necessary privileges and technical skills to pull off the necessary updates.
