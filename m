From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra slaves disk full
Date: Sun, 17 Jul 2016 11:33:48 +0000
Message-ID: <16995.c233177620@nixpkgs.nixlore.dev>
In-Reply-To: <16995@nixpkgs.nixlore.dev>
References: <16995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16995#issuecomment-233177620
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed an issue this week that was causing disk full on the central machine (https://github.com/NixOS/hydra/commit/dd32033657fc7d6a755c2feae1714148ee43fc7e), and I just bumped the GC limit from 50 GB to 100 GB. AFAIK, the main culprit here is the ability to download/view build results in the Hydra web interface, since that requires fetching store paths from the S3 binary cache.

Not sure what's up with the build slaves though. Maybe the GC frequency should be increased, but it's already running 4 times a day. I don't have access to the Macs, but it's possible they're not running the garbage collector periodically.

(Adding more machines won't help BTW until hydra-queue-runner learns about locality, i.e. becomes clever enough to assign builds to machines in a way that minimizes the number of store paths on each machine.)
