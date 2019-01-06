From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backport cpufreq opts to 18.09
Date: Sun, 06 Jan 2019 12:19:17 +0000
Message-ID: <53187.c451737310@nixpkgs.nixlore.dev>
In-Reply-To: <53187@nixpkgs.nixlore.dev>
References: <53187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53187#issuecomment-451737310
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated this PR to not change the existing `powerManagement.cpuFreqGovernor` option.  It also has been updated to not add the `powerManagement.cpufreq.governor` option.

All this current PR does is add two additional options:

- `powerManagement.cpufreq.max`
- `powerManagement.cpufreq.min`

@Mic92 This should fix your concerns with changing the current `powerManagement.cpuFreqGovernor` option.

@Infinisil This should be ready for review.  This is simply a backport of https://github.com/NixOS/nixpkgs/pull/53301 to 18.09.
