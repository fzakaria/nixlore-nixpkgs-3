From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstrim: Add service
Date: Tue, 30 May 2017 13:17:31 +0000
Message-ID: <26205.c304874991@nixpkgs.nixlore.dev>
In-Reply-To: <26205@nixpkgs.nixlore.dev>
References: <26205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26205#issuecomment-304874991
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the cycle, where do the units get installed? If they're installed in the same output as the binaries, you shouldn't get a cycle. Then you also don't need to patch out the ExecStart paths and don't need to override ExecStart in the module. (The usefulness of the `arguments` option is debatable IMHO.)

Yes, a `wantedBy` is needed to pull in the timer.
