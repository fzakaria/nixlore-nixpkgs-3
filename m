From: "DaGenix" <DaGenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fireperf: init at 0.4.0
Date: Tue, 15 Dec 2026 04:15:42 +0000
Message-ID: <593361.c7723210021@nixpkgs.nixlore.dev>
In-Reply-To: <593361@nixpkgs.nixlore.dev>
References: <593361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593361#issuecomment-7723210021
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coolcuber - in addition to updated to fireperf 0.4.0 (the latest version), I also borrowed some improvements from another PR to package fireperf which was opened a few days after this original PR (#594448). Improvements relative to that PR:

* I include liburing so that we build with uring support and I patch a test file so that tests work
* I implement an update script. The script from #594448 didn't appear to work for me since its pulling from a non-standard location that nix-update doesn't support
