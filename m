From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS/NixOps best practices for small lab?
Date: Mon, 03 Aug 2015 17:48:41 +0000
Message-ID: <9099.c127346918@nixpkgs.nixlore.dev>
In-Reply-To: <9099@nixpkgs.nixlore.dev>
References: <9099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9099#issuecomment-127346918
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like some workflow tips for how to manage a small computer lab with NixOS (and potentially NixOps). The lab is less than 10 machines and has no dedicated system administrator. Ideally each machine could be managed independently by different people but they could also be synchronized.

NixOps would imply that all your machines are managed from a central one.  This may not be ideal for your use case.

> NixOS version is not being tracked by Git.

NixOS version is reported by a program named `nixos-version`.  You can use it[1] to track which nixpkgs version you are based on.  What you can do, is have one directory to hold each computer configuration, and then have everybody run a script to update the git-submodule reference to the nixpkgs repository at the revision returned by `nixos-version`.

[1] https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/update-channel-branches.sh#L59-L66
