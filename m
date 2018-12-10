From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect Home Directory Permissions
Date: Mon, 10 Dec 2018 13:56:38 +0000
Message-ID: <10888.c445823385@nixpkgs.nixlore.dev>
In-Reply-To: <10888@nixpkgs.nixlore.dev>
References: <10888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10888#issuecomment-445823385
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see a few ways to handle this:
1. Have update-users-groups.pl implicitly create intermediate directories. I did this in #50857

2. Require the user explicitly make the directories outside Nix and treat it as a mutable component. In this case I think we should warn/error when the directories are not configured correctly.

3. Require the user to explicitly configure the directories and ownership within Nix. As @Mic92 said, "We don't really know, what the intention of the users is in that case. The upper directory could be also owned by the user itself."

Personally I think 1 or 3 are better than 2. For 1 vs 3, on the one hand we want Nix to do something sensible and secure like make the directories so the user definition works. On the other hand, create-users-groups.pl isn't pure and depends on the current state of the system, breaking reproducibility.

Q: Do we rely on packages to create log directories at runtime if required?
