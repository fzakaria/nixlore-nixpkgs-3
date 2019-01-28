From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgbackup configuration creates borg-repo before filesystems are mounted
Date: Mon, 28 Jan 2019 09:15:56 +0000
Message-ID: <54747.c458050370@nixpkgs.nixlore.dev>
In-Reply-To: <54747@nixpkgs.nixlore.dev>
References: <54747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54747#issuecomment-458050370
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you read the comment above the line you're referencing? The repo directory needs to exist prior to starting the systemd unit because otherwise, systemd will fail due to a nonexistant directory being specified in `ReadWritePaths`. The latter is used for additional security. It has the affect that borg can't access any other than the specified paths.

In order to make the unit wait for the appropriate filesystems to be mounted, we could use [`RequiresMountsFor`](https://www.freedesktop.org/software/systemd/man/systemd.unit.html#RequiresMountsFor=). Would that solve your problem?

PS: Next time, please ping the maintainer of the respective NixOS module or package.
