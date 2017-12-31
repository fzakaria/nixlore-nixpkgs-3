From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Clamav privatetmp
Date: Sun, 31 Dec 2017 16:05:03 +0000
Message-ID: <33228.c354611634@nixpkgs.nixlore.dev>
In-Reply-To: <33228@nixpkgs.nixlore.dev>
References: <33228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33228#issuecomment-354611634
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, actually I just tried adding https://github.com/NixOS/nixpkgs/pull/33230/commits/7a711db20c56d7067fa8bf674bd210485eb2d8b1 to the daemon that runs `clamdscan` and run `clamav` with `PrivateTmp` enabled, and I'm hitting the same issue of `clamsmtp` not being able to pass files through `clamdscan` via `/tmp`, even after having manually restarted both services.

Did I miss something?
